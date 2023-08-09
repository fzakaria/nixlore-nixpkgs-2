From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 13:29:02 +0000
Message-ID: <247256.rc1288485524@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287545520@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287545520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288485524
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -103,9 +105,21 @@ in
> [...]
>          description = lib.mdDoc "The location of the config files for xrdp.";
>        };
> +
> +      extraConfDirCommands = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = lib.mdDoc "Extra commands to run on the default confDir constructor";
> +      };

I added an example that I was using to test some stuff, and an extra replace to show how another setting can be changed
