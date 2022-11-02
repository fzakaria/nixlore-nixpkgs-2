From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa fails to build on aarch64-darwin
Date: Wed, 02 Nov 2022 20:58:27 +0000
Message-ID: <199220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199220
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *mesa*

### Build log
```
[1077/1078] Linking static target src/glx/libglx.a
[1078/1078] Linking target src/glx/libGL.1.dylib
buildPhase completed in 33 seconds
installing
install flags: install
[1/9] Generating src/git_sha1.h with a custom command
[1/2] Installing files.
Installing src/mapi/shared-glapi/libglapi.0.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib
Installing src/mapi/es1api/libGLESv1_CM.1.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib
Installing src/mapi/es2api/libGLESv2.2.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib
Installing src/gallium/targets/dri/libgallium_dri.so to /nix/store/7pmab9bri6pc4y5phkmfdqlwavmc01jx-mesa-22.2.2-drivers/lib/dri
Installing src/glx/libGL.1.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/KHR/khrplatform.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/KHR/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES/egl.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES/gl.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES/glext.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES/glplatform.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES2/gl2.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES2/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES2/gl2ext.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES2/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES2/gl2platform.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES2/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES3/gl3.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES3/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES3/gl31.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES3/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES3/gl32.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES3/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES3/gl3ext.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES3/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GLES3/gl3platform.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GLES3/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GL/gl.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GL/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GL/glcorearb.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GL/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GL/glext.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GL/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GL/glx.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GL/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GL/glxext.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GL/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/include/GL/internal/dri_interface.h to /nix/store/1ds2sh20vns2zq2zljcgv6kycib4i0nh-mesa-22.2.2-dev/include/GL/internal/
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/src/util/00-mesa-defaults.conf to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/share/drirc.d
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/build/meson-private/glesv1_cm.pc to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/pkgconfig
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/build/meson-private/glesv2.pc to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/pkgconfig
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/build/meson-private/dri.pc to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/pkgconfig
Installing /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/build/meson-private/gl.pc to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/pkgconfig
Installing symlink pointing to libglapi.0.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/libglapi.dylib
Installing symlink pointing to libGLESv1_CM.1.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/libGLESv1_CM.dylib
Installing symlink pointing to libGLESv2.2.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/libGLESv2.dylib
Installing symlink pointing to libGL.1.dylib to /nix/store/xf9hi5h9ynjjpnrmdbijnhg153zr3fnh-mesa-22.2.2/lib/libGL.dylib
Running custom install script '/nix/store/14sv2h3nag638062j87lg3ic4z8ipgis-python3-3.10.8/bin/python3.10 /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/bin/install_megadrivers.py /private/tmp/nix-build-mesa-22.2.2.drv-0/mesa-22.2.2/build/src/gallium/targets/dri/libgallium_dri.so /nix/store/7pmab9bri6pc4y5phkmfdqlwavmc01jx-mesa-22.2.2-drivers/lib/dri swrast_dri.so'
mv: missing file operand
Try 'mv --help' for more information.
```

### Additional context

#196310

### Notify maintainers

@primeos @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(user): `"darwin, home-manager, nixpkgs, nur-packages"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199220
