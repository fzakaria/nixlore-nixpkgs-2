From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Wed, 08 Dec 2021 15:06:58 +0000
Message-ID: <149102.rc764951204@nixpkgs.nixlore.dev>
In-Reply-To: <149102.rc764493232@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.rc764493232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r764951204
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
> @@ -0,0 +1,143 @@
> [...]
> +          };
> +        };
> +
> +        tmpfiles.rules = [
> +          "L+ ${workDir}/config.yaml - - - - ${
> +          settingsFormat.generate "dave-config" cfg.settings
> +        }"
> +        ];

Done at micromata/dave#36
