From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Type all limit options
Date: Wed, 08 Dec 2021 22:57:33 +0000
Message-ID: <149412.rc765308404@nixpkgs.nixlore.dev>
In-Reply-To: <149412.patch.7b5fb05a0d43@nixpkgs.nixlore.dev>
References: <149412@nixpkgs.nixlore.dev> <149412.patch.7b5fb05a0d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149412#discussion_r765308404
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -648,6 +650,51 @@ let
> [...]
> +        description = "Type of this limit";
> +        type = enum [ "-" "hard" "soft" ];
> +        default = "-";
> +      };
> +
> +      item = mkOption {
> +        description = "Item this limit applies to";
> +        type = enum [

Are we sure this list won't need to be extended?
