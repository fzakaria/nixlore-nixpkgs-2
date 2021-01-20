From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build webkitgtk on darwin
Date: Wed, 20 Jan 2021 20:57:34 +0000
Message-ID: <110218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110218
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Can't build webkitgtk on darwin

**To Reproduce**
Steps to reproduce the behavior:
1. Try to build gnome3.webkitgtk package on darwin

**Expected behavior**
Package is successfully built

**Additional context**
```
-- Checking for module 'libtasn1'
--   Found libtasn1, version 4.16.0
-- Found Libtasn1: /nix/store/v7x2c8d4kk59mll0sxs36bb4n25a1ama-libtasn1-4.16.0/lib/libtasn1.dylib
CMake Error at Source/cmake/OptionsGTK.cmake:328 (message):
  Either GLX or EGL is needed for ENABLE_GRAPHICS_CONTEXT_GL.
Call Stack (most recent call first):
  Source/cmake/WebKitCommon.cmake:58 (include)
  CMakeLists.txt:173 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-webkitgtk-2.30.3.drv-0/webkitgtk-2.30.3/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-webkitgtk-2.30.3.drv-0/webkitgtk-2.30.3/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/yw733bab2shqx9m2arzm2cm7pxyakxfr-webkitgtk-2.30.3.drv' failed with exit code 1
cannot build derivation '/nix/store/x5hzjb5gm6i4k7mkfzlqfa43kl45q230-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dvdl92l9lw0c424818gl337433ch8yg8-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3y6mdri98phszqvnixs8sf44yz83hb89-darwin-system-21.03pre263904.2fbc36f3d89+darwin4.0000000.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3y6mdri98phszqvnixs8sf44yz83hb89-darwin-system-21.03pre263904.2fbc36f3d89+darwin4.0000000.drv' failed
```
**Notify maintainers**

@hedning @jtojnar @worldofpeace @dasj19

**Metadata**
- system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(yevhenshymotiuk): `"darwin, home-manager, nixpkgs-21.03pre263904.2fbc36f3d89"`
 - nixpkgs: `/Users/yevhenshymotiuk/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome3.webkitgtk
# a list of nixos modules affected by the problem
module: webkitgtk
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110218
