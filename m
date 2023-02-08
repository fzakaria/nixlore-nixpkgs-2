From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 03:44:54 +0000
Message-ID: <215222.rc1099621040@nixpkgs.nixlore.dev>
In-Reply-To: <215222.rc1099611614@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.rc1099611614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1099621040
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,100 @@
> [...]
> +          bool
> +          int
> +          (nonEmptyListOf str)
> +          str
> +        ]);
> +
> +        options = {
> +          a = mkOption {

I'm also not super happy with it but I think this would be against the spirit of https://github.com/NixOS/rfcs/pull/42.
However we could file a PR upstream that introduces e.g. `-address` as an alias for `-a`.
