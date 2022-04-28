From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Thu, 28 Apr 2022 04:58:34 +0000
Message-ID: <170359.rc860482091@nixpkgs.nixlore.dev>
In-Reply-To: <170359.rc860439372@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev> <170359.rc860439372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#discussion_r860482091
X-GitHub-Login: AndersonTorres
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

https://github.com/NixOS/rfcs/pull/107
