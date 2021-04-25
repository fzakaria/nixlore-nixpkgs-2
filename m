From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Sun, 25 Apr 2021 16:41:49 +0000
Message-ID: <120568.rc619842949@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc619768069@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc619768069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r619842949
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    confFile = mkOption {
> +      default = "/etc/AdGuardHome.yaml";
> +      type = path;
> +      description = ''
> +        Path to the config file.
> +      '';
> +    };

The application also fails the initial set-up if the config file is not writable.
