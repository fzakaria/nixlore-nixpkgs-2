From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickemu: fails w/ "Couldn't find current GLX or EGL context"
Date: Sat, 13 May 2023 07:36:44 +0000
Message-ID: <231561.c1546586781@nixpkgs.nixlore.dev>
In-Reply-To: <231561@nixpkgs.nixlore.dev>
References: <231561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231561#issuecomment-1546586781
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> non-NixOS
> GL-related error

https://nixos.org/manual/nixpkgs/unstable/#nix-on-gnulinux
> If you are using a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider launching OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of `libglvnd` and `mesa.drivers` in `LD_LIBRARY_PATH`.

Check if https://github.com/guibou/nixGL works around it for you.
