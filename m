From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/nix.gc: Add optional randomized delay
Date: Fri, 18 Sep 2020 22:58:10 +0000
Message-ID: <98192.rc491227877@nixpkgs.nixlore.dev>
In-Reply-To: <98192.rc491073404@nixpkgs.nixlore.dev>
References: <98192@nixpkgs.nixlore.dev> <98192.rc491073404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98192#discussion_r491227877
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -41,6 +41,19 @@ in
> [...]
>  
> +      randomizedDelaySec = mkOption {
> +        default = "0";
> +        type = types.str;
> +        example = "45min";
> +        description = ''
> +          Add a randomized delay before each garbage collection.
> +          The delay will be chozen between zero and this value.

Oops, fixed :)
