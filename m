From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 08 Aug 2023 19:13:45 +0000
Message-ID: <247256.rc1287545520@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1287545520
X-GitHub-Login: chvp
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

Can you add an example when people would want to use this?
