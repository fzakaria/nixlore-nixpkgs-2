From: "herostrat" <herostrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autogen fail to build outside /nix/store
Date: Tue, 08 Dec 2020 16:28:27 +0000
Message-ID: <106165.c740741694@nixpkgs.nixlore.dev>
In-Reply-To: <106165@nixpkgs.nixlore.dev>
References: <106165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106165#issuecomment-740741694
X-GitHub-Login: herostrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be a similar problem?

```
Patching '/nix/store/17jb64wlx1cswhabby658fbr67y0mpkl-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-dev/lib/pkgconfig/autoopts.pc' includedir to output /nix/store/17jb64wlx1cswhabby658fbr67y0mpkl-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin
shrinking /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin/bin/columns
shrinking /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin/bin/getdefs
shrinking /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin/bin/xml2ag
shrinking /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin/bin/autogen
armv7l-unknown-linux-gnueabihf-strip is /nix/store/77lzki7dadfgprrzx9f8rc2v9bbsa5hy-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-strip
stripping (with command armv7l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin/bin 
patching script interpreter paths in /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin
checking for references to /tmp/nix-build-autogen-5.18.16-armv7l-unknown-linux-gnueabihf.drv-0/ in /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin...
RPATH of binary /nix/store/m5czba271bq53qq6imi9x5rfly6wp0gi-autogen-5.18.16-armv7l-unknown-linux-gnueabihf-bin/bin/columns contains a forbidden reference to /tmp/nix-build-autogen-5.18.16-armv7l-unknown-linux-gnueabihf.drv-0/
builder for '/nix/store/zlpcx5bj9ph7jhv863kahsx4zafq8p15-autogen-5.18.16-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
```
