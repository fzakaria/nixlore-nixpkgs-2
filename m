From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcium: init at 0.4.1
Date: Tue, 10 Jan 2023 17:39:27 +0000
Message-ID: <209645.rc1066091787@nixpkgs.nixlore.dev>
In-Reply-To: <209645.r1242701496@nixpkgs.nixlore.dev>
References: <209645@nixpkgs.nixlore.dev> <209645.r1242701496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209645#discussion_r1066091787
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/antic/default.nix b/pkgs/development/libraries/antic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, mpir
> +, gmp
> +, mpfr
> +, flint
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "antic";

Is this still relevant since you opened an other PR for adding antic?
