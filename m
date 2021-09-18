From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gimp:_2.10.24_=E2=86=92_2.10.28?=
Date: Sat, 18 Sep 2021 13:41:48 +0000
Message-ID: <138410.c922278195@nixpkgs.nixlore.dev>
In-Reply-To: <138410@nixpkgs.nixlore.dev>
References: <138410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138410#issuecomment-922278195
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
  CC       gui.o
gui.c:285:36: error: use of undeclared identifier 'GDK_OSX_BIG_SUR'; did you mean 'GDK_OSX_TIGER'?
  if (gdk_quartz_osx_version () >= GDK_OSX_BIG_SUR)
                                   ^~~~~~~~~~~~~~~
                                   GDK_OSX_TIGER
/nix/store/zfafclah6qr545n47kwp5jv44mg2zybv-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdkquartz.h:46:3: note: 'GDK_OSX_TIGER' declared here
  GDK_OSX_TIGER = 4,
  ^
1 error generated.
```

down to us using an old macos sdk?
