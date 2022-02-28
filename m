From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Mon, 28 Feb 2022 02:49:57 +0000
Message-ID: <161985.rc815547823@nixpkgs.nixlore.dev>
In-Reply-To: <161985.rc815366576@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.rc815366576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815547823
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -51,6 +51,12 @@
>  , buildFlags ? ""
>  , buildFlagsArray ? ""
>  
> +# string or list of strings used to filter out packages
> +, excludedPackages ? ""
> +
> +# string or list of strings used to determine packages to build
> +, subPackages ? ""

feels weird to me tbh, but ok.
