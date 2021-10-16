From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] unbound: enable tests
Date: Sat, 16 Oct 2021 06:06:40 +0000
Message-ID: <141830.rc730218019@nixpkgs.nixlore.dev>
In-Reply-To: <141830.patch.2c210049d686@nixpkgs.nixlore.dev>
References: <141830@nixpkgs.nixlore.dev> <141830.patch.2c210049d686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141830#discussion_r730218019
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -8,6 +8,7 @@
>  , dns-root-data
>  , pkg-config
>  , makeWrapper
> +, yacc

looks like yacc is an alias to bison
