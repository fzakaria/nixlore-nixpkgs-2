From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music: init at 1.2.1
Date: Mon, 17 Jul 2023 05:02:33 +0000
Message-ID: <243429.c1637384805@nixpkgs.nixlore.dev>
In-Reply-To: <243429@nixpkgs.nixlore.dev>
References: <243429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243429#issuecomment-1637384805
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, this is result:

```
$ tree -L 3 result/
 result
├──  bin
│  └──  netease-cloud-music
├──  lib
│  └──  netease-cloud-music
│     ├──  libdouble-conversion.so.1
│     ├──  libjpeg.so.8
│     ├──  libqcef.so.1 -> libqcef.so.1.1.4
│     ├──  libqcef.so.1.1.4
│     ├──  libQt5Core.so.5
│     ├──  libQt5DBus.so.5
│     ├──  libQt5EglFSDeviceIntegration.so.5
│     ├──  libQt5Gui.so.5
│     ├──  libQt5Network.so.5
│     ├──  libQt5Qml.so.5
│     ├──  libQt5Svg.so.5
│     ├──  libQt5WebChannel.so.5
│     ├──  libQt5Widgets.so.5
│     ├──  libQt5X11Extras.so.5
│     ├──  libQt5XcbQpa.so.5
│     ├──  libQt5Xml.so.5
│     ├──  libudev.so.1
│     ├──  libXtst.so.6
│     ├──  plugins
│     └──  qcef
└──  share
   ├──  applications
   │  └──  netease-cloud-music.desktop
   ├──  doc
   │  └──  netease-cloud-music
   └──  icons
      └──  hicolor
```
