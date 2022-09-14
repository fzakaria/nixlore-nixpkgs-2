From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 14 Sep 2022 18:45:31 +0000
Message-ID: <191171.rc971178473@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc970846512@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc970846512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r971178473
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -250,58 +251,191 @@ let
> [...]
> +      default = false;
> +    };
> +    unfree = lib.mkOption {
> +      type = bool;
> +      default = false;
> +    };
> +
> +    issues = lib.mkOption {

Yes, this is from #177272, but I copied it over in order to test some more complex type checks. I'll remove it before merging.
