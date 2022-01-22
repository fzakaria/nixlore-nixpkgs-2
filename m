From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:00:04 +0000
Message-ID: <156113.rc790174472@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790106522@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790106522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790174472
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> [...]
> +        '';
> +      };
> +
> +      logLevel = mkOption {
> +        type = types.enum [ "info" "debug" "warn" "error" ];
> +        default = "info";
> +        description = ''
> +          Set the log verbosity.

Those description were direct copy-pastes from the original documentation of the software, but I do prefer your more succinct proposals.
