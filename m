From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vulkan-sdk: 1.3.254 -> 1.3.257
Date: Mon, 17 Jul 2023 15:53:35 +0000
Message-ID: <243780.rc1265573686@nixpkgs.nixlore.dev>
In-Reply-To: <243780.patch.e0aa468565fd@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev> <243780.patch.e0aa468565fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780#discussion_r1265573686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>      owner = "KhronosGroup";
>      repo = "Vulkan-ValidationLayers";
>      rev = "v${version}";
> -    hash = "sha256-hh/lCXSKq8xmygVsFFOGu79DvBvBPcc1l1e5wQskK7M=";
> +    hash = "sha256-YsFhSgL/2YPq0Cbs9rFWzUf17UCfwrqLnhx7AmNNR1M=";

```
""}}}' from '<brace-enclosed initializer list>' to 'const std::unordered_multimap<unsigned int, RequiredSpirvInfo>'
  310 | };
      | ^
      | |
      | <brace-enclosed initializer list>
/build/source/layers/vulkan/generated/spirv_validation_helper.cpp: In function 'const char* string_SpvCapability(uint32_t)':
/build/source/layers/vulkan/generated/spirv_validation_helper.cpp:692:20: error: 'CapabilityCooperativeMatrixKHR' is not a member of 'spv'; did you mean 'CapabilityCooperativeMatrixNV'?
  692 |          case spv::CapabilityCooperativeMatrixKHR:
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                    CapabilityCooperativeMatrixNV
make[2]: *** [layers/CMakeFiles/vvl.dir/build.make:818: layers/CMakeFiles/vvl.dir/vulkan/generated/spirv_validation_helper.cpp.o] Error 1
```
