From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 11:09:07 +0000
Message-ID: <218182.c1445056766@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#issuecomment-1445056766
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 I am now getting the following error and have no idea what to do with it:

```
/nix/store/561wgc73s0x1250hrgp7jm22hhv7yfln-bash-5.2-p15/bin/bash ../../libtool  --tag=CC   --mode=link gcc -I/nix/store/qxfdxjwd1n8izbn5csg6bm925zfzibhv-glib-2.74.3-dev/include -I/nix/store/qxfdxjwd1n8izbn5csg6bm925zfzibhv-glib-2.74.3-dev/include/glib-2.0 -I/nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/glib-2.0/include -I/nix/store/6v8jpxn9y5q4w9zc2a58lc6acjvh7kqp-libgee-0.20.6-dev/include/gee-0.8 -I/nix/store/rk6xybfxq8yfl66vxl4r27n5jbd9dv9x-json-glib-1.6.6-dev/include/json-glib-1.0   -Wno-unused-but-set-variable -Wno-unused-function -Wno-unused-variable -g -O2 -Wall  -export-dynamic -export-symbols ./click.sym -version-info 4:0:4  -o libclick-0.4.la -rpath ut/lib database.lo deb822.lo framework.lo hooks.lo osextras.lo paths.lo query.lo user.lo -L/nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib -L/nix/store/lm6xq4ji13cy2kgdql4ibfmllfzsxb4q-libgee-0.20.6/lib -L/nix/store/isd7cnvghrspnm1gj6cz5141523bms0c-json-glib-1.6.6/lib -ljson-glib-1.0 -lgio-2.0 -lgee-0.8 -lgobject-2.0 -lglib-2.0 
libtool:   error: only absolute run-paths are allowed
make[4]: *** [Makefile:543: libclick-0.4.la] Error 1
make[4]: Leaving directory '/build/source/lib/click'
make[3]: *** [Makefile:469: all] Error 2
make[3]: Leaving directory '/build/source/lib/click'
make[2]: *** [Makefile:390: all-recursive] Error 1
make[2]: Leaving directory '/build/source/lib'
make[1]: *** [Makefile:450: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:379: all] Error 2
```

Would appreciate any help (:
