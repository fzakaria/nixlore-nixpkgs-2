From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: fix missing dependency on darwin
Date: Tue, 18 Jul 2023 21:41:33 +0000
Message-ID: <244180.r1535941754@nixpkgs.nixlore.dev>
In-Reply-To: <244180@nixpkgs.nixlore.dev>
References: <244180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244180#pullrequestreview-1535941754
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs newer SDK for x86_64-darwin.
```
In file included from /tmp/nix-build-supertuxkart-1.4.drv-0/source/lib/graphics_engine/src/ge_compressor_astc_4x4.cpp:4:
In file included from /tmp/nix-build-supertuxkart-1.4.drv-0/source/lib/graphics_engine/src/ge_vulkan_command_loader.hpp:4:
In file included from /tmp/nix-build-supertuxkart-1.4.drv-0/source/lib/graphics_engine/include/vulkan_wrapper.h:13:
/tmp/nix-build-supertuxkart-1.4.drv-0/source/lib/graphics_engine/include/vk_mvk_moltenvk.h:29:10: fatal error: 'IOSurface/IOSurfaceRef.h' file not found
#include <IOSurface/IOSurfaceRef.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-supertuxkart-1.4.drv-0/source/lib/graphics_engine/include/vk_mvk_moltenvk.h:29:10: note: did not find header 'IOSurfaceRef.h' in framework 'IOSurface' (loaded from '/nix/store/aqv6fxaj2cmv14xkhh1vqj0qzcch32v2-apple-framework-IOSurface/Library/Frameworks')
```
