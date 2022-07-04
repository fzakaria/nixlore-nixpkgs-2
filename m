From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-random: 2.0.0 -> 3.0.0
Date: Mon, 04 Jul 2022 07:17:59 +0000
Message-ID: <165651.rc912695708@nixpkgs.nixlore.dev>
In-Reply-To: <165651.patch.7969600f19b6@nixpkgs.nixlore.dev>
References: <165651@nixpkgs.nixlore.dev> <165651.patch.7969600f19b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165651#discussion_r912695708
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-random/default.nix b/pkgs/development/ocaml-modules/mirage-random/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildDunePackage rec {
>    pname = "mirage-random";
> -  version = "2.0.0";
> +  version = "3.0.0";
>  
>    useDune2 = true;

This line can be dropped.
