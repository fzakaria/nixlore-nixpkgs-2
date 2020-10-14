From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Wed, 14 Oct 2020 19:28:44 +0000
Message-ID: <94049.rc504920317@nixpkgs.nixlore.dev>
In-Reply-To: <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r504920317
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -1,6 +1,53 @@
> [...]
> +, wayland
> +}:
> +# vulkan-validation-layers requires a custom glslang version, while glslang requires
> +# custom versions for spirv-tools and spirv-headers
> +# The vulkan-validation-layers dependency is taken from:
> +# https://github.com/KhronosGroup/Vulkan-ValidationLayers/blob/master/scripts/known_good.json
> +# While those for glslang are taken from:
> +# https://github.com/KhronosGroup/Vulkan-ValidationLayers/blob/master/scripts/known_good.json

```suggestion
# vulkan-validation-layers requires a custom glslang version, while glslang requires
# custom versions for spirv-tools and spirv-headers. The git hashes required for all
# of these deps is documented upstream here: 
# https://github.com/KhronosGroup/Vulkan-ValidationLayers/blob/master/scripts/known_good.json
```
