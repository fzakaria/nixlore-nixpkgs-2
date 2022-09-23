From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Fri, 23 Sep 2022 00:55:51 +0000
Message-ID: <189123.rc978190221@nixpkgs.nixlore.dev>
In-Reply-To: <189123.rc959693125@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.rc959693125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r978190221
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
>  
>    server = "${caddy}/bin/caddy";
>    linkcheck = "${linkchecker}/bin/linkchecker";
> +  nixpkgs = pkgs.path;

This can be considered technical debt. I have some impetus to chew through this upstream in the foreseeable future, as I pledged to modernize styx.

For the context (and timeframe) of this PR (thank you, btw), it should be considered inamovible.
