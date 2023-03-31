From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Fri, 31 Mar 2023 22:30:18 +0000
Message-ID: <192465.rc1154956063@nixpkgs.nixlore.dev>
In-Reply-To: <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev> <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#discussion_r1154956063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/upscayl/default.nix b/pkgs/applications/video/upscayl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  extraPkgs = pkgs: with pkgs; [ vulkan-headers vulkan-loader ];
> +
> +  meta = with lib; {
> +    description = "Free and Open Source AI Image Upscaler";
> +    homepage = "https://upscayl.github.io/";
> +    maintainers = with maintainers; [ tim ];
> +    platforms = platforms.linux ;

```suggestion
    platforms = platforms.linux;
```
