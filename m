From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncnn: 20220721 -> 20220729
Date: Thu, 15 Sep 2022 20:25:03 +0000
Message-ID: <183668.c1248577568@nixpkgs.nixlore.dev>
In-Reply-To: <183668@nixpkgs.nixlore.dev>
References: <183668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183668#issuecomment-1248577568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ncnn` is not building for me anymore.

```
error: builder for '/nix/store/m4i7p1wdmy0ynawdqbpwgwj9g7qq0dph-ncnn-20220729.drv' failed with exit code 1;
       last 10 log lines:
       >   The following imported targets are referenced, but are missing:
       >   SPIRV-Tools-opt
       > Call Stack (most recent call first):
       >   /nix/store/g42wrfayn2pjk85x793aibw07s7hyqvg-glslang-1.3.224.0/lib/cmake/OSDependentTargets.cmake:5 (include)
       >   CMakeLists.txt:481 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/m4i7p1wdmy0ynawdqbpwgwj9g7qq0dph-ncnn-20220729.drv'.
error: 1 dependencies of derivation '/nix/store/j5il26rpfrh0fgy84xfidlqmx104g87y-Real-ESRGAN-ncnn-vulkan-0.1.3.2.drv' failed to build
```

Tagging maintainers: @TilCreator
