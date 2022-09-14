From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 14 Sep 2022 13:58:20 +0000
Message-ID: <191171.rc970846512@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r970846512
X-GitHub-Login: sternenseemann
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

This is new, please split into a separate change.
