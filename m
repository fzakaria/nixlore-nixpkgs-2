From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Wed, 15 Sep 2021 16:28:24 +0000
Message-ID: <137899.rc709353230@nixpkgs.nixlore.dev>
In-Reply-To: <137899.rc709344725@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev> <137899.rc709344725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#discussion_r709353230
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -42,12 +43,10 @@ mkDerivation {
>    CXXFLAGS = [
>      "-I${lib.getDev xorgserver}/include/xorg"
>      "-I${lib.getDev xf86inputsynaptics}/include/xorg"
> +    "-I${lib.getDev xf86inputevdev}/include/xorg"
> +    "-I${lib.getDev xf86inputlibinput}/include/xorg"

```
result-dev
├── include
│   └── xorg
│       └── libinput-properties.h
├── lib
│   └── pkgconfig
│       └── xorg-libinput.pc
└── nix-support
    └── propagated-build-inputs
```
