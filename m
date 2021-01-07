From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Thu, 07 Jan 2021 03:41:49 +0000
Message-ID: <107784.rc553092311@nixpkgs.nixlore.dev>
In-Reply-To: <107784.rc550839962@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.rc550839962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r553092311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
> @@ -4,16 +4,31 @@ sourcePerArch:
> [...]
> +, freetype
>  , libffi
> +, xorg
> +, zlib
> +# runtime dependencies
> +, cups
> +# runtime dependencies for GTK+ Look and Feel
> +, enableGTK ? true

or enableGTKSupport. I don't think there is any style for that.
