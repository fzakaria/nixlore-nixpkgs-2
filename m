From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [skip treewide] treewide: treefmt with nixfmt
Date: Sun, 28 Nov 2021 02:06:21 +0000
Message-ID: <147608.rc757832277@nixpkgs.nixlore.dev>
In-Reply-To: <147608@nixpkgs.nixlore.dev>
References: <147608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147608#discussion_r757832277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -15,27 +15,11 @@
> [...]
> -    mapAttrs
> -    trace;
> -in
> -
> -rec {
> +    isInt attrNames isList isAttrs substring addErrorContext attrValues
> +    concatLists concatStringsSep const elem generators head id isDerivation
> +    isFunction mapAttrs trace;

This is fully incompatible with nixpkgs-fmt because it will happily change this back which is very suboptimal.
