From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: 0.5.11 -> 0.5.12
Date: Wed, 17 Jan 2024 09:45:54 +0000
Message-ID: <226435.rc1455105059@nixpkgs.nixlore.dev>
In-Reply-To: <226435.rc1454005183@nixpkgs.nixlore.dev>
References: <226435@nixpkgs.nixlore.dev> <226435.rc1454005183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226435#discussion_r1455105059
X-GitHub-Login: vbgl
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

No, it does not depend on `fmt`. It used to build fine for OCaml 4.03–4.07.
