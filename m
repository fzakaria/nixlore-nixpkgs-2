From: "smasher164" <smasher164@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcium: init at 0.4.1
Date: Wed, 11 Jan 2023 01:50:30 +0000
Message-ID: <209645.rc1066502720@nixpkgs.nixlore.dev>
In-Reply-To: <209645.rc1066091787@nixpkgs.nixlore.dev>
References: <209645@nixpkgs.nixlore.dev> <209645.rc1066091787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209645#discussion_r1066502720
X-GitHub-Login: smasher164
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

This branch was just forked off the other branch, since it depends on antic. But once that goes in, I can rebase it on master.
