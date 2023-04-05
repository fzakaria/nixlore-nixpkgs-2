From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: Introduce overrides
Date: Wed, 05 Apr 2023 19:44:06 +0000
Message-ID: <224845.c1498024534@nixpkgs.nixlore.dev>
In-Reply-To: <224845@nixpkgs.nixlore.dev>
References: <224845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224845#issuecomment-1498024534
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/nh85dbk0z0gs066w6zh6g5dznz0v7jn9-chicken-gl-utils-0.8.0.drv' failed with exit code 70;
       last 10 log lines:
       > /build/gl-utils-0.8.0/gl-utils-core.c:13:10: fatal error: epoxy/gl.h: No such file or directory
       >    13 | #include <epoxy/gl.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       >
       > Error: shell command terminated with non-zero exit status 256: 'gcc' '/build/gl-utils-0.8.0/gl-utils-core.c' -o '/build/gl-utils-0.8.0/gl-utils-core.o' -c  -fno-strict-aliasing -fwrapv -DHAV
E_CHICKEN_CONFIG_H -DC_ENABLE_PTABLES -Os -fomit-frame-pointer -fPIC -DPIC -DC_SHARED -I/build/gl-utils-0.8.0 -I/nix/store/4khq6crr0vmrk73mp92pccnbxfwh4i50-chicken-5.3.0/include/chicken
       >
       > Error: shell command terminated with nonzero exit code
       > 256
       > "sh /build/gl-utils-0.8.0/gl-utils.build.sh"
       For full logs, run 'nix log /nix/store/nh85dbk0z0gs066w6zh6g5dznz0v7jn9-chicken-gl-utils-0.8.0.drv'.
error: 2 dependencies of derivation '/nix/store/3yc1n7sszbnnm6v1i397119wggkdy0x1-chicken-gl-type-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aa62qsn953mwxgvbnjm2r9v6kq2xah1r-chicken-glls-0.12.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ah2vv8yjx2y3iy48cq3sn2ysqdif3kd4-chicken-noise-0.2.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/rnb3nnz275zryj40yhg48clschdssh9p-chicken-hypergiant-0.5.3.drv' failed to build
```
Should we put some libs in `propagatedBuildInputs`?
