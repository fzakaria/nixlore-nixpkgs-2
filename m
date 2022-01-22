From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Sat, 22 Jan 2022 20:13:34 +0000
Message-ID: <152474.rc790180671@nixpkgs.nixlore.dev>
In-Reply-To: <152474.patch.260bdcf048b9@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.patch.260bdcf048b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r790180671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mkdir -p $out/bin $out/share
> +    cp realesrgan-ncnn-vulkan $out/bin/
> +    cp -r ${models}/models $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "NCNN implementation of Real-ESRGAN. Real-ESRGAN aims at developing Practical Algorithms for General Image Restoration.";
> +    homepage = "github.com/xinntao/Real-ESRGAN-ncnn-vulkan";

```suggestion
    homepage = "https://github.com/xinntao/Real-ESRGAN-ncnn-vulkan";
```
