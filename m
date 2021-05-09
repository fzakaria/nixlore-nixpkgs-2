From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.mauikit: 1.2.1 -> 1.2.2
Date: Sun, 09 May 2021 23:38:51 +0000
Message-ID: <122332.c835942772@nixpkgs.nixlore.dev>
In-Reply-To: <122332@nixpkgs.nixlore.dev>
References: <122332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122332#issuecomment-835942772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/qt-kde I fixed the error above but now I'm running into
```
qrc:/main.qml:24:1: Type Maui.ApplicationWindow unavailable
file:///nix/store/zv012hma819dwmx420n44ws1j3wj0caf-mauikit-1.2.2/lib/qt-5.15.2/qml/org/mauikit/controls/ApplicationWindow.qml:341:34: Type Maui.WindowControls unavailable
file:///nix/store/zv012hma819dwmx420n44ws1j3wj0caf-mauikit-1.2.2/lib/qt-5.15.2/qml/org/mauikit/controls/labs/WindowControlsLinux.qml:8:1: module "org.kde.appletdecoration" is not installed
```
I see that Arch has a package [libappletdecoration](https://archlinux.org/packages/community/x86_64/libappletdecoration/) but cannot find an equivalent one in Nixpkgs. Can you point me in the right direction?
