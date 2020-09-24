From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Thu, 24 Sep 2020 06:02:35 +0000
Message-ID: <94049.rc494057564@nixpkgs.nixlore.dev>
In-Reply-To: <94049.rc487028825@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.rc487028825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r494057564
X-GitHub-Login: CajuM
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

Done
