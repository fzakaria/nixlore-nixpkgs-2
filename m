From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr-1: darwin add missing carbon framework
Date: Wed, 25 Aug 2021 10:22:46 +0000
Message-ID: <135630.c905374036@nixpkgs.nixlore.dev>
In-Reply-To: <135630@nixpkgs.nixlore.dev>
References: <135630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135630#issuecomment-905374036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log:

```
> libtool: link: clang -dynamiclib -Wl,-flat_namespace -Wl,-undefined -Wl,suppress -o .libs/liblqr-1.0.dylib  .libs/lqr_gradient.o .libs/lqr_rwindow.o .libs/lqr_energy.o .libs/lqr_cursor.o .libs/lqr_carver.o .libs/lqr_carver_list.o .libs/lqr_carver_bias.o .libs/lqr_carver_rigmask.o .libs/lqr_vmap.o .libs/lqr_vmap_list.o .libs/lqr_progress.o   -L/nix/store/hklsvd1i69hh7piqjg1677wdd5811zyc-glib-2.68.3/lib -lglib-2.0 -lm  -O2   -install_name  /nix/store/jd865s86wrigljc8dz3bsdpn60vvl9xg-liblqr-1-0.4.2/lib/liblqr-1.0.dylib -compatibility_version 4 -current_version 4.2 -Wl,-single_module
       > ld: file not found: /System/Library/Frameworks/Carbon.framework/Versions/A/Carbon for architecture x86_64
       > clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [Makefile:357: liblqr-1.la] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-liblqr-1-0.4.2.drv-0/source/lqr'
       > make[1]: *** [Makefile:332: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-liblqr-1-0.4.2.drv-0/source'
       > make: *** [Makefile:242: all] Error 2
       For full logs, run 'nix log /nix/store/44arhqagymk43czci79lv1l856wb9z26-liblqr-1-0.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/jmkl2c0w2knjfri1d84aaxwg91cbql4m-imagemagick-7.1.0-4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3d213idp2wi06g1gh01jmab4wxdqsngz-inkscape-1.1.drv' failed to build
````

Not sure why this suddenly fails to build. We didn't update the version.
