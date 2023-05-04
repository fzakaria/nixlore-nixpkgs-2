From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Even more more vulkan updates
Date: Thu, 04 May 2023 01:31:05 +0000
Message-ID: <229749.rc1184455077@nixpkgs.nixlore.dev>
In-Reply-To: <229749.rc1184303385@nixpkgs.nixlore.dev>
References: <229749@nixpkgs.nixlore.dev> <229749.rc1184303385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229749#discussion_r1184455077
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -50,14 +67,13 @@ stdenv.mkDerivation rec {
> [...]
>      vulkan-headers
>      wayland
>    ];
>  
>    cmakeFlags = [
>      "-DGLSLANG_INSTALL_DIR=${glslang}"
> -    "-DSPIRV_HEADERS_INSTALL_DIR=${spirv-headers}"
> +    "-DSPIRV_HEADERS_INSTALL_DIR=${spirv-headers'}"

I don't know if there's precedent for using `'` this way in nixpkgs, but I think it makes for pretty poor readability.
