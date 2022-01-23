From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Sun, 23 Jan 2022 02:10:23 +0000
Message-ID: <152474.rc790204941@nixpkgs.nixlore.dev>
In-Reply-To: <152474.rc790180658@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.rc790180658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r790204941
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, libwebp
> +, ncnn
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Real-ESRGAN-ncnn-vulkan";
> +  version = "0.1.3.2";
> +  version_models = "0.2.3.0";

What would be a good solution for having 2 different version in 1 package, the 2 ideas I can come up with are: creating a second package (the models by themself wouldn't be of much use, but automatic updating would probably be easier) or just write the version number in the models url?
