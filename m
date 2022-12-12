From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:48:51 +0000
Message-ID: <205190.rc1046427587@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.8496683ec95f@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.8496683ec95f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046427587
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
> @@ -22,6 +22,7 @@ with pkgs; stdenv.mkDerivation {
>      docgen lists 'List manipulation functions'
>      docgen debug 'Debugging functions'
>      docgen options 'NixOS / nixpkgs option handling'
> +    docgen path 'Path functions'

 - Also touched by https://github.com/NixOS/nixpkgs/pull/205643, so perhaps you could review.
