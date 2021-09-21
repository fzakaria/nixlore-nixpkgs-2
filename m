From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: use ghostscript-fonts for letter avatars
Date: Tue, 21 Sep 2021 18:19:01 +0000
Message-ID: <138823.rc713303666@nixpkgs.nixlore.dev>
In-Reply-To: <138823.patch.db7a3fc0bf21@nixpkgs.nixlore.dev>
References: <138823@nixpkgs.nixlore.dev> <138823.patch.db7a3fc0bf21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138823#discussion_r713303666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -34,7 +34,7 @@ let
>      gawk
>  
>      # Image optimization
> -    imagemagick
> +    imagemagickBig # imagemagickBig is used to get get ghostscript fonts, needed for local letter avatars

I think we should overwrite the imagemagick input.
