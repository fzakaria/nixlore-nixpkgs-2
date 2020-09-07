From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Mon, 07 Sep 2020 11:49:03 +0000
Message-ID: <97242.c688274056@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-688274056
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 

```
g++ -c -include .pch/Qt5ScriptTools -pipe -O2 -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -Wextra -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -Wno-format-overflow -D_REENTRANT -fPIC -DQT_NO_LINKED_LIST -DQT_NO_FOREACH -DQT_NO_JAVA_STYLE_ITERATORS -DQT_NO_LINKED_LIST -DQT_NO_USING_NAMESPACE -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_SCRIPTTOOLS_LIB -DQT_BUILDING_QT -DQT_NO_CAST_TO_ASCII -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_DEPRECATED_WARNINGS_SINCE=0x060000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_CORE_LIB -DQT_SCRIPT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I../../include -I../../include/QtScriptTools -I../../include/QtScriptTools/5.15.0 -I../../include/QtScriptTools/5.15.0/QtScriptTools -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtCore/5.15.0 -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtCore/5.15.0/QtCore -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtCore -I../../include/QtScript -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtWidgets/5.15.0 -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtWidgets/5.15.0/QtWidgets -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtGui/5.15.0 -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtGui/5.15.0/QtGui -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtWidgets -isystem /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtGui -I.moc -I/nix/store/2lq8rfylf189k156gs6zazgylwlzknmr-mesa-20.1.6-dev/include -isystem /nix/store/b26ykgmakpia34cfh7nnzfdbhyjdsf3p-icu4c-67.1-dev/include -isystem /nix/store/ki8k1a2pkpf862pxa0pms0j9mwjcb2xd-zlib-1.2.11-dev/include -isystem /nix/store/9jpzb241mmpgz58q9w4l1h1pnq1czzam-libjpeg-turbo-2.0.4-dev/include -isystem /nix/store/76vbhi70zjsc3g7c9s9k58x6afbwmhma-harfbuzz-2.7.1-dev/include -isystem /nix/store/0qca6xlbp8wx0w6n61lh3qdyi0i1wflh-openssl-1.1.1g-dev/include -I/nix/store/rqnq7pbn7hi5z83jnknllkd62gcka3xp-libX11-1.6.8/include -I/nix/store/azsql6d986w9k4a159vipx9c9rwhpmmr-libXext-1.3.4/include -I/nix/store/pc3cam81k384x27wp2ig4l4akk1mr3zx-libXrender-0.9.10/include -I/nix/store/cb95yri6cadm68vhmszq7w9gzc3gbqw2-cups-2.3.3-dev/include -I/nix/store/8338xvhrpw0zjf5m6mbwav2hbx4vs6f7-mariadb-connector-c-3.1.8/include -I/nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/mkspecs/linux-g++ -o .obj/qscriptbreakpointswidgetinterface.o debugging/qscriptbreakpointswidgetinterface.cpp
In file included from gui/qt/util/timetooltip.moc.cpp:10:
gui/qt/util/timetooltip.hpp:49:18: error: field 'mPainterPath' has incomplete type 'QPainterPath'
   49 |     QPainterPath mPainterPath;
      |                  ^~~~~~~~~~~~
In file included from /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtGui/qbrush.h:49,
                 from /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtGui/qpalette.h:46,
                 from /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtWidgets/qwidget.h:48,
                 from /nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtWidgets/QWidget:1,
                 from gui/qt/util/timetooltip.hpp:27,
                 from gui/qt/util/timetooltip.moc.cpp:10:
/nix/store/nldjrsfcjwb4jmqgbv7vli5gnrzymxnw-qtbase-5.15.0-dev/include/QtGui/qmatrix.h:54:7: note: forward declaration of 'class QPainterPath'
   54 | class QPainterPath;
```
