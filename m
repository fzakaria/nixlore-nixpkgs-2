From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 02 Sep 2022 13:26:54 +0000
Message-ID: <119132.rc961678752@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc961127048@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc961127048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961678752
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,438 @@
> [...]
> +      path = with pkgs; [
> +        gawk
> +        imagemagick
> +        libwebp
> +        file
> +
> +        # Optional:
> +        # gifsicle jpegoptim optipng pngquant

Don't know why I commented them. I don't think they should be configurable, I just enabled them in 8c7d8971d551ffa85a2cd5a99a9f489f1c343ac3.
