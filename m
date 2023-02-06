From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambootracker: 0.6.0 -> 0.6.1
Date: Mon, 06 Feb 2023 16:56:16 +0000
Message-ID: <214913.c1419407953@nixpkgs.nixlore.dev>
In-Reply-To: <214913@nixpkgs.nixlore.dev>
References: <214913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214913#issuecomment-1419407953
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll assume that issue 1 will get fixed treewide in the future then.

Also pushed a Qt6 variant now, works on x86_64-linux but I'm unable to test it on Darwin because my macOS version is too old to run any Qt6 binaries. Gonna have to leave that one to either ofborg or a reviewer ¯\\\_(ツ)\_/¯
```
configuring
QMAKEPATH=/nix/store/xbsjv054li93p6gzn0f8kpyzcryriznl-qtbase-6.4.2-dev:/nix/store/mx8b39jf0rgxnnwrcyc2hiyqzyqlb88r-qttools-6.4.2-dev:/nix/store/a0zyddp0g8bb895kxic38mxq54avaa97-qtdeclarative-6.4.2-dev:/nix/store/lm6c0ffvkbn1q5xps1i0ksxl0s2qvkpf-qtshadertools-6.4.2-dev:/nix/store/6zkmf6j37q6xn23gz3gcaw895048z52p-qt5compat-6.4.2-dev
qmake PREFIX=/nix/store/3nmzqbx9gpy7baw562agy4475iplwq4n-bambootracker-0.6.1 NIX_OUTPUT_OUT=/nix/store/3nmzqbx9gpy7baw562agy4475iplwq4n-bambootracker-0.6.1 NIX_OUTPUT_DEV=/nix/store/3nmzqbx9gpy7baw562agy4475iplwq4n-bambootracker-0.6.1 NIX_OUTPUT_BIN=/nix/store/3nmzqbx9gpy7baw562agy4475iplwq4n-bambootracker-0.6.1 NIX_OUTPUT_QML=/nix/store/3nmzqbx9gpy7baw562agy4475iplwq4n-bambootracker-0.6.1/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/3nmzqbx9gpy7baw562agy4475iplwq4n-bambootracker-0.6.1/lib/qt-6/plugins CONFIG+=release CONFIG+=system_rtaudio CONFIG+=system_rtmidi
dyld: Symbol not found: _NSAppearanceNameDarkAqua
  Referenced from: /nix/store/z154sm1m3g2pfrbfxavwm03a6anadl2f-qtbase-6.4.2/lib/libQt6Core.6.dylib (which was built for Mac OS X 10.14)
  Expected in: /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
 in /nix/store/z154sm1m3g2pfrbfxavwm03a6anadl2f-qtbase-6.4.2/lib/libQt6Core.6.dylib
/nix/store/hkyidc6gli1s55vhs7xhhdhq29igq8zf-qmake6-hook/nix-support/setup-hook: line 31:  2139 Abort trap: 6           qmake "${qmakeFlags[@]}"
```
