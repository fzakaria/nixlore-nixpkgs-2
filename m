From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gox: use buildGoModule
Date: Sun, 05 Jun 2022 22:01:11 +0000
Message-ID: <176478.c1146890597@nixpkgs.nixlore.dev>
In-Reply-To: <176478@nixpkgs.nixlore.dev>
References: <176478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176478#issuecomment-1146890597
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't make wrapper creation to work here for some reason:
```
gox> post-installation fixup
gox> shrinking RPATHs of ELF executables and libraries in /nix/store/kbnh1mafh1bf0gnybs6rhgbyx32nzvda-gox-1.0.1
gox> shrinking /nix/store/kbnh1mafh1bf0gnybs6rhgbyx32nzvda-gox-1.0.1/bin/gox
gox> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
gox> strip is /nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/strip
gox> stripping (with command strip and flags -S) in /nix/store/kbnh1mafh1bf0gnybs6rhgbyx32nzvda-gox-1.0.1/bin
gox> patching script interpreter paths in /nix/store/kbnh1mafh1bf0gnybs6rhgbyx32nzvda-gox-1.0.1
gox> checking for references to /build/ in /nix/store/kbnh1mafh1bf0gnybs6rhgbyx32nzvda-gox-1.0.1...
gox> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
error: output '/nix/store/kbnh1mafh1bf0gnybs6rhgbyx32nzvda-gox-1.0.1' is not allowed to refer to the following paths:
         /nix/store/4mz4navg6bwavsfkwzpphbsm284ns087-go-1.17.10
```
Any help would be appreciated.
