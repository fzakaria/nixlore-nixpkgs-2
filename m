From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 21 Feb 2022 22:46:24 +0000
Message-ID: <161280.rc811464504@nixpkgs.nixlore.dev>
In-Reply-To: <161280.patch.826c21549169@nixpkgs.nixlore.dev>
References: <161280@nixpkgs.nixlore.dev> <161280.patch.826c21549169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161280#discussion_r811464504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -18,19 +18,19 @@
> [...]
>  # TODO:
>  #  * move some plugins (e.g., SQL plugins) to dedicated derivations to avoid
>  #    false build-time dependencies
>  
>  stdenv.mkDerivation rec {
> -  name = "qt-${vers}";
> +  pname = "qt";
> +  version = "${v_maj}.${v_min}";

Could we also remove v_maj and v_min?
