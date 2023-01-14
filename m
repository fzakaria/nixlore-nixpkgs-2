From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Sat, 14 Jan 2023 00:02:11 +0000
Message-ID: <210307.rc1070169818@nixpkgs.nixlore.dev>
In-Reply-To: <210307.rc1069329292@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.rc1069329292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1070169818
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,133 @@
> [...]
> +        scriptArgs = "--nobrowser";
> +
> +        serviceConfig = {
> +          Type = "simple";
> +          Restart = "on-failure";
> +          # User and group
> +          User = cfg.user;
> +          Group = cfg.group;

I was not aware this feature existed, so if it not simply setting the environment to have `$HOME`, then I not sure how you would go about it. I would need an example as I can't seem find any good ones online.
