QT += widgets printsupport

TARGET = spectrum_analyzer
TEMPLATE = app

CONFIG += c++11
INCLUDEPATH += qcustomplot
INCLUDEPATH += fftw-arm/include

HEADERS = \
    mainwindow.h \
    dspthread.h \
    spectrumdata.h \
    qcustomplot/qcustomplot.h

SOURCES = \
    main.cpp \
    mainwindow.cpp \
    dspthread.cpp \
    qcustomplot/qcustomplot.cpp

LIBS += -Wl,--whole-archive $$PWD/fftw-arm/lib/libfftw3.a -Wl,--no-whole-archive -lpthread -lm

target.path = /root
INSTALLS += target
