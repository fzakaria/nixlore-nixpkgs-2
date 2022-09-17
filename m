From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Natron: openfx-arena broken
Date: Sat, 17 Sep 2022 05:00:10 +0000
Message-ID: <191609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191609
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `openfx-arena`

### Build log
```
error: builder for '/nix/store/2pr3rq2smv4c0z447yw4zfijfba0vyra-openfx-arena-2.3.15.drv' failed with exit code 2;
       last 10 log lines:
       >       |                      ^
       > /nix/store/8kkw7mi6n5hzjyi6fmc3p9ssvdg1gxy5-imagemagick-7.1.0-35-dev/include/ImageMagick-7/MagickCore/magick-type.h:184:20: note: to match this '('
       >   184 | #  define IsNaN(a) ((a) != (a))
       >       |                    ^
       > ../OpenFX/Support/include/ofxsCore.h:193:15: note: in expansion of macro 'IsNaN'
       >   193 |   inline bool IsNaN     (double x) { return (std::isnan)(x);    }
       >       |               ^~~~~
       > make[1]: *** [../OpenFX/Support/Plugins/Makefile.master:83: Linux-64-release/ReadPSD.o] Error 1
       > make[1]: Leaving directory '/build/openfx-arena-Natron-2.3.15/Bundle'
       > make: *** [Makefile:13: Bundle] Error 2
       For full logs, run 'nix log /nix/store/2pr3rq2smv4c0z447yw4zfijfba0vyra-openfx-arena-2.3.15.drv'.
error: 1 dependencies of derivation '/nix/store/fil70y6fhcxmqjmi0ykpc9ygmnc01r5g-natron-2.3.15.drv' failed to builderror: builder for '/nix/store/2pr3rq2smv4c0z447yw4zfijfba0vyra-openfx-arena-2.3.15.drv' failed with exit code 2;
       last 10 log lines:
       >       |                      ^
       > /nix/store/8kkw7mi6n5hzjyi6fmc3p9ssvdg1gxy5-imagemagick-7.1.0-35-dev/include/ImageMagick-7/MagickCore/magick-type.h:184:20: note: to match this '('
       >   184 | #  define IsNaN(a) ((a) != (a))
       >       |                    ^
       > ../OpenFX/Support/include/ofxsCore.h:193:15: note: in expansion of macro 'IsNaN'
       >   193 |   inline bool IsNaN     (double x) { return (std::isnan)(x);    }
       >       |               ^~~~~
       > make[1]: *** [../OpenFX/Support/Plugins/Makefile.master:83: Linux-64-release/ReadPSD.o] Error 1
       > make[1]: Leaving directory '/build/openfx-arena-Natron-2.3.15/Bundle'
       > make: *** [Makefile:13: Bundle] Error 2
       For full logs, run 'nix log /nix/store/2pr3rq2smv4c0z447yw4zfijfba0vyra-openfx-arena-2.3.15.drv'.
error: 1 dependencies of derivation '/nix/store/fil70y6fhcxmqjmi0ykpc9ygmnc01r5g-natron-2.3.15.drv' failed to build
```

### Additional context
This is a bug fixed in a newer version.

### Notify maintainers
@puffnfresh


### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.54, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"agenix, home-manager-21.11, nixos-21.11.337714.9bc0e974545, sops-nix"`
 - channels(thegergo02): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191609
