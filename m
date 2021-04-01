From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] chromium: 89.0.4389.90 -> 89.0.4389.114
Date: Thu, 01 Apr 2021 19:12:49 +0000
Message-ID: <118246.c812114879@nixpkgs.nixlore.dev>
In-Reply-To: <118246@nixpkgs.nixlore.dev>
References: <118246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118246#issuecomment-812114879
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails reproducibly for me.
```
configuring
Done. Made 15864 targets from 2665 files in 10714ms
building
ninja: Entering directory `out/Release'
[1717/1717] LINK ./mksnapshot.stampstampassembler.o[Kn.o.ooKKK)fault)
ninja: Entering directory `out/Release'
[3/3] LINK ./chrome_sandboxome_sandbox/sandbox.o_linux.o
ninja: Entering directory `out/Release'
[6429/44266] CXX obj/third_party/angle/libANGLE_base/MemoryProgramCache.otogen.oltins.o[Klt)efault)lt)lt)[Kt)[K[Ke:default)[Kt)ult)model-legacy.js
../../third_party/angle/src/libANGLE/MemoryProgramCache.cpp:24:9: warning: 'USE_SYSTEM_ZLIB' macro redefined [-Wmacro-redefined]
#define USE_SYSTEM_ZLIB
        ^
<command line>:48:9: note: previous definition is here
#define USE_SYSTEM_ZLIB 1
        ^
1 warning generated.
[6522/44266] CXX obj/third_party/angle/src/libANGLE/renderer/vulkan/angle_vulkan_backend/vk_internal_shaders_autogen.oain/linux/unbundle:default)efault)
../../third_party/angle/src/libANGLE/renderer/vulkan/vk_internal_shaders_autogen.cpp:13:9: warning: 'USE_SYSTEM_ZLIB' macro redefined [-Wmacro-redefined]
#define USE_SYSTEM_ZLIB
        ^
<command line>:38:9: note: previous definition is here
#define USE_SYSTEM_ZLIB 1
        ^
1 warning generated.
[6595/44266] CC obj/third_party/fontconfig/fontconfig/fcxml.od/theme_support:theme_support-typescript(//build/toolchain/linux/unbundle:default)[K)
../../third_party/fontconfig/src/src/fcxml.c:3609:6: warning: ignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result]
            strerror_r (errno_, ebuf, BUFSIZ);
            ^~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~
1 warning generated.
client_loop: send disconnect: Broken pipe
error: unexpected end-of-file
builder for '/nix/store/mwj5jx4nimybx00hq7vhqmi7ldkrmmfl-chromium-unwrapped-89.0.4389.114.drv' failed with exit code 1
cannot build derivation '/nix/store/zfbrsfz1fxqdhk8diyx74nvwp3zv4yk4-chromium-89.0.4389.114.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vdz323f2l5lhw6f58pj8y9ivcc4nd4gd-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d2ghc972s3rhvrh3rxvwwz8776w4ihdy-nixos-system-machine-20.09pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dyypk3x8hg27hjqj87s1ymk889f66fya-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mgfjnrrbqb1mpnyrzh6h23wz7igh4glw-nixos-test-driver-chromium-stable.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7pjib5ydzbyrbb21vndyx0glycbqz213-vm-test-run-chromium-stable.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7pjib5ydzbyrbb21vndyx0glycbqz213-vm-test-run-chromium-stable.drv' failed
```
