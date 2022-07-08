From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fonttools: fix for darwin
Date: Fri, 08 Jul 2022 14:42:45 +0000
Message-ID: <179760.c1179067806@nixpkgs.nixlore.dev>
In-Reply-To: <179760@nixpkgs.nixlore.dev>
References: <179760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179760#issuecomment-1179067806
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.10-skia-pathops still failed on aarch64-darwin https://hydra.nixos.org/build/183135948/nixlog/1

```
ninja: Entering directory `/private/tmp/nix-build-python3.10-skia-pathops-0.7.2.drv-0/skia-pathops-0.7.2/build/temp.macosx-11.0-arm64-3.10/src/cpp/skia-builder/skia'
[1/614] compile ../../../../../../src/cpp/skia-builder/skia/src/core/SkStrikeSpec.cppzation.cpp
FAILED: obj/src/core/libskia.SkStrikeSpec.o 
c++ -MD -MF obj/src/core/libskia.SkStrikeSpec.o.d -DSK_HAS_ANDROID_CODEC -DNDEBUG -DSK_SUPPORT_GPU=0 -DSK_ENABLE_SKSL -DSK_ASSUME_GL=1 -DSK_ENABLE_API_AVAILABLE -DSK_GAMMA_APPLY_TO_A8 -DSKIA_IMPLEMENTATION=1 -I../../../../../../src/cpp/skia-builder/skia -Wno-attributes -fstrict-aliasing -fPIC -fvisibility=hidden -march=armv7-a -mfpu=neon -mthumb -isysroot /nix/store/84a61ak6rv7kmmgg49jg9vssr9dc7l7g-SDKs/MacOSX11.0.sdk -O3 -std=c++17 -fvisibility-inlines-hidden -fno-exceptions -fno-rtti -c ../../../../../../src/cpp/skia-builder/skia/src/core/SkStrikeSpec.cpp -o obj/src/core/libskia.SkStrikeSpec.o
clang-11: error: the clang compiler does not support '-march=armv7-a'
```
