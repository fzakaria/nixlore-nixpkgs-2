From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: 1475 -> 1495, yuzu-ea: 3702-> 3754
Date: Thu, 13 Jul 2023 21:30:20 +0000
Message-ID: <243304.rc1263070945@nixpkgs.nixlore.dev>
In-Reply-To: <243304.patch.f8fe1f679bd6@nixpkgs.nixlore.dev>
References: <243304@nixpkgs.nixlore.dev> <243304.patch.f8fe1f679bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243304#discussion_r1263070945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/sources.nix b/pkgs/applications/emulators/yuzu/sources.nix
> @@ -1,19 +1,19 @@
> [...]
>    mainline = {
> -    version = "1475";
> -    hash = "sha256:1948lqk89k7b48skcikjx3i3f8nwb6n6sh2bf00qqbchr8i27gpm";
> +    version = "1495";
> +    hash = "sha256:0sf8v8jd05z101ij7ggnwjf78jwylr3w4a8fw4375gwmmgvzghn5";
>    };
>  
>    ea = {

```
-- Found enet: /nix/store/f1w5nz0qwn5jxvb96k9s8ydih4xabmpv-enet-1.3.17/lib/libenet.so (found suitable version "1.3.17", minimum required is "1.3") 
-- Found inih: /nix/store/x6fww8l5fiby4wk3rp8af9ghjnd5x98p-inih-56/lib/libinih.so (found suitable version "56", minimum required is "52") found components: INIReader 
-- Could NOT find LLVM: found neither LLVMConfig.cmake nor llvm-config.cmake 
-- Found lz4: /nix/store/wcxbnwsz734mn3zhmgwyw53bm7jpqp6m-lz4-1.9.4/lib/liblz4.so (found version "1.9.4") 
-- Found nlohmann_json: /nix/store/50p0i50b6yx99lma7r44sarwzjfpsrx6-nlohmann_json-3.11.2/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found suitable version "3.11.2", minimum required is "3.8") 
-- Found Opus: /nix/store/yinrgklacv7is1pigw5694fs5m64lf66-libopus-1.4/lib/libopus.so (found suitable version "1.4", minimum required is "1.3") 
-- Found ZLIB: /nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib/libz.so (found suitable version "1.2.13", minimum required is "1.2")  
-- Found zstd: /nix/store/sg2279wfznmyqhc9ir4iabf5w81zz3ij-zstd-1.5.5-dev/lib/cmake/zstd/zstdConfig.cmake (found suitable version "1.5.5", minimum required is "1.5") 
CMake Error at /nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Vulkan: Found unsuitable version "1.3.254", but required is
  at least "1.3.256" (found
  /nix/store/m6h7g1l8byqfh4zrjzrhxw5svm7dypbi-vulkan-loader-1.3.254/lib/libvulkan.so,
  found components: glslangValidator)
Call Stack (most recent call first):
  /nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:598 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/share/cmake-3.26/Modules/FindVulkan.cmake:597 (find_package_handle_standard_args)
  CMakeLists.txt:300 (find_package)
-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/khdzz7zsq2qyjyvsv7wa4sl438m0d7fa-yuzu-mainline-1495.drv' failed with exit code 1;
```
