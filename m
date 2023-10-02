From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 08:40:46 +0000
Message-ID: <254405.rc1342421103@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1342413649@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1342413649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1342421103
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,131 @@ in
> [...]
> +
> +      setFlakeRegistry = mkOption {
> +        type = types.bool;
> +
> +        default = false;
> +
> +        description = mdDoc ''
> +          Whether to set nixpkgs in the local flake registry and disable the

Ah, not quite the one nixos is built out of, which means my docs are bad. I will write better ones than I wrote while originally writing this whilst tired at nixcon tomorrow :)
