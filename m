From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ogre: 1.12.1 -> 1.12.9, cegui: enable build on darwin
Date: Sun, 20 Dec 2020 16:31:44 +0000
Message-ID: <99727.c748629770@nixpkgs.nixlore.dev>
In-Reply-To: <99727@nixpkgs.nixlore.dev>
References: <99727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99727#issuecomment-748629770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99727` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ogre

  2 packages built:

- cegui
- ogre1_10
```
-- Configuring done
CMake Error at Components/Overlay/CMakeLists.txt:42 (add_library):
  Cannot find source file:

    /tmp/nix-build-ogre-1.12.9.drv-0/source/build/imgui-1.77/imgui.cpp

  Tried extensions .c .C .c++ .cc .cpp .cxx .cu .m .M .mm .h .hh .h++ .hm
  .hpp .hxx .in .txx .f .F .for .f77 .f90 .f95 .f03 .ispc


CMake Error at Components/Overlay/CMakeLists.txt:42 (add_library):
  No SOURCES given to target: OgreOverlay


CMake Generate step failed.  Build files cannot be regenerated correctly.
```
