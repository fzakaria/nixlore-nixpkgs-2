From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Thu, 28 Apr 2022 03:24:30 +0000
Message-ID: <170359.rc860439372@nixpkgs.nixlore.dev>
In-Reply-To: <170359.patch.9ded9f110028@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev> <170359.patch.9ded9f110028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#discussion_r860439372
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/harec.nix b/pkgs/development/compilers/hare/harec.nix
> @@ -0,0 +1,46 @@
> [...]
> +, fetchFromSourcehut
> +, qbe
> +, scdoc
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "harec";
> +  version = "0.pre+date=2022-04-25";

Is this kind of versioning allowed? Wouldn't be better to use the unstable format?
