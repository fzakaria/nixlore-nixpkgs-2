From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Sun, 23 Jan 2022 21:22:28 +0000
Message-ID: <152474.rc790332638@nixpkgs.nixlore.dev>
In-Reply-To: <152474.rc790180658@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.rc790180658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r790332638
X-GitHub-Login: SuperSandro2000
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

I think the easiest would be if we just download the latest model and update the URL which could be done via a custom update  script.
