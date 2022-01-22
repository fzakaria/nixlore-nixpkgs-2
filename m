From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 05:35:58 +0000
Message-ID: <156113.rc790106522@nixpkgs.nixlore.dev>
In-Reply-To: <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790106522
X-GitHub-Login: roosemberth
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

Nitpick: Options are not intended to be actions but rather properties.

```suggestion
          Logging level.
```
