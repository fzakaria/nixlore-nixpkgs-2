From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.88 -> 1.89
Date: Wed, 16 Nov 2022 13:15:03 +0000
Message-ID: <201444.c1317003459@nixpkgs.nixlore.dev>
In-Reply-To: <201444@nixpkgs.nixlore.dev>
References: <201444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201444#issuecomment-1317003459
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201444` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cemu

  3 packages built:

- imgui
- imtui
- sony-headphones-client

Regarding CEMU, it was related to "lack of space on my device", which is strange because I have no issues with storage.
```
error: builder for '/nix/store/4kxq2yj5id3dcf2qihpm5mmih98511al-cemu-2.0-13.drv' failed with exit code 2;
       last 10 log lines:
       >       | ^
       > compilation terminated.
       > make[2]: *** [src/Cemu/CMakeFiles/CemuComponents.dir/build.make:157: src/Cemu/CMakeFiles/CemuComponents.dir/napi/napi_act.cpp.o] Error 1
       > /build/source/src/Cemu/Logging/CemuLogging.cpp:270: fatal error: error writing to /build/ccUWNWqS.s: No space left on device
       >   270 | }
       >       |
       > compilation terminated.
       > make[2]: *** [src/Cemu/CMakeFiles/CemuComponents.dir/build.make:141: src/Cemu/CMakeFiles/CemuComponents.dir/Logging/CemuLogging.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:501: src/Cemu/CMakeFiles/CemuComponents.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/4kxq2yj5id3dcf2qihpm5mmih98511al-cemu-2.0-13.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/ims616wq2wmg3y8424k44lwbx9z1fk5a-review-shell.drv' failed to build
```
