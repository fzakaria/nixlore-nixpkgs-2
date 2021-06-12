From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-gcrypt: init at 0.2.1
Date: Sat, 12 Jun 2021 15:17:30 +0000
Message-ID: <126645.rc650403193@nixpkgs.nixlore.dev>
In-Reply-To: <126645.patch.d6fcc1b806c3@nixpkgs.nixlore.dev>
References: <126645@nixpkgs.nixlore.dev> <126645.patch.d6fcc1b806c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126645#discussion_r650403193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, texinfo
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-gcrypt";
> +  version = "0.2.1";
> +
> +  src = fetchurl {

Can we use fetchFromGitea instead?
