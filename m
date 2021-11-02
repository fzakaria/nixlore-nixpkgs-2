From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] SDL2_*: fix cross
Date: Tue, 02 Nov 2021 18:19:21 +0000
Message-ID: <144092.c958011244@nixpkgs.nixlore.dev>
In-Reply-To: <144092@nixpkgs.nixlore.dev>
References: <144092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144092#issuecomment-958011244
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsCross.aarch64-multiplatform.SDL_image fails to build:
```
checking for SDL - version >= 1.2.10... no
*** The sdl-config script installed by SDL could not be found
*** If SDL was installed in PREFIX, make sure PREFIX/bin is in
*** your path, or set the SDL_CONFIG environment variable to the
*** full path to sdl-config.
configure: error: *** SDL version 1.2.10 not found!
builder for '/nix/store/ad597w9lpyz4pyjifc2whbfc99vp8v9c-SDL_image-aarch64-unknown-linux-gnu-1.2.12.drv' failed with exit code 1
```
