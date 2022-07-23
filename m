From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 14:22:33 +0000
Message-ID: <182551.rc928129168@nixpkgs.nixlore.dev>
In-Reply-To: <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r928129168
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-cyPqbVEbASZdbUTHnlC8zDmDMiziwbEL9WDcCdN4GFo=";
> +  };
> +  sourceRoot = "source/src";
> +
> +  patches = [
> +    ./cmakelists.patch
> +    ./models_path.patch

I think a quick comment explaining what these do would be nice.
