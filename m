From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: add vendorHash
Date: Thu, 28 Jul 2022 23:35:00 +0000
Message-ID: <183520.rc932754660@nixpkgs.nixlore.dev>
In-Reply-To: <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
References: <183520@nixpkgs.nixlore.dev> <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183520#discussion_r932754660
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -98,7 +113,7 @@ let
>        fi
>      '' + ''
>        if [ -d vendor ]; then
> -        echo "vendor folder exists, please set 'vendorSha256 = null;' in your expression"
> +        echo "vendor folder exists, please set 'vendorSha256 = null;' or 'vendorHash = null;' in your expression"

First here as well.
