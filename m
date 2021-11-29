From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Mon, 29 Nov 2021 16:42:37 +0000
Message-ID: <141856.rc758544219@nixpkgs.nixlore.dev>
In-Reply-To: <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r758544219
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -32,14 +32,11 @@ in rec {
>  
>    # https://docs.npmjs.com/files/package.json#license
>    # TODO: support expression syntax (OR, AND, etc)
> -  spdxLicense = licstr:
> +  getLicenseFromSpdxId = licstr:

This is backwards incompatible. We should fix that with an alias.
