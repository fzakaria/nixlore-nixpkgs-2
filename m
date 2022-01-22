From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:32:46 +0000
Message-ID: <156113.rc790177263@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790107279@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790107279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790177263
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> [...]
> +      environmentFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        example = "/etc/secrets/rmfakecloud.env";
> +        description = ''
> +          Path to an environment file.
> +          This can be used to securely store tokens and secrets outside of the
> +          world-readable Nix store.

Not that I know of, unfortunately :(
