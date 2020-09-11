From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Fri, 11 Sep 2020 13:01:14 +0000
Message-ID: <94049.rc487028825@nixpkgs.nixlore.dev>
In-Reply-To: <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r487028825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -1,23 +1,27 @@
> [...]
>      repo = "Vulkan-ValidationLayers";
>      rev = "sdk-${version}";
> -    sha256 = "1sz0388cr018ldx6ziplvk4v3zbg44pww77kv6kv5wxl69plwfcn";
> +    sha256 = "1yfas7q122kx74nbjk3wxlyacysgncvlvq081a5dp238m88vkmbj";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig cmake python3  ];
> +  nativeBuildInputs = [ pkgconfig cmake python3 spirv-headers ];

The fact it's only the headers needed, doesn't justify putting it in native IMO.
