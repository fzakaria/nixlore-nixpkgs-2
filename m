From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: 0.5.11 -> 0.5.12
Date: Wed, 17 Jan 2024 12:07:53 +0000
Message-ID: <226435.rc1455394140@nixpkgs.nixlore.dev>
In-Reply-To: <226435.rc1454005183@nixpkgs.nixlore.dev>
References: <226435@nixpkgs.nixlore.dev> <226435.rc1454005183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226435#discussion_r1455394140
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -6,12 +6,12 @@
>  
>  buildDunePackage rec {
>    pname = "luv";
> -  version = "0.5.11";
> +  version = "0.5.12";
>    useDune2 = true;

The change to doCheck screwed me over, I reverted it and added a comment
