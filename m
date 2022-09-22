From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Thu, 22 Sep 2022 16:33:52 +0000
Message-ID: <189123.rc977870608@nixpkgs.nixlore.dev>
In-Reply-To: <189123.rc959693125@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.rc959693125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r977870608
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
>  
>    server = "${caddy}/bin/caddy";
>    linkcheck = "${linkchecker}/bin/linkchecker";
> +  nixpkgs = pkgs.path;

@ericsagnes or @blaggacao
could you chip in here, why we need a nixpkgs path here? Do you maybe have an alternative way of including styx in `nixpkgs` ?
