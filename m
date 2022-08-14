From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sun, 14 Aug 2022 13:31:16 +0000
Message-ID: <182551.rc945290826@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc933883231@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc933883231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r945290826
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    "-DUSE_SYSTEM_NCNN=1"
> +    "-DUSE_SYSTEM_WEBP=1"
> +    "-DGLSLANG_TARGET_DIR=${glslang}/lib/cmake"
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ vulkan-headers vulkan-loader glslang libwebp ncnn ]
> +    ++ lib.optional (!stdenv.isDarwin) libgcc;

ping?
