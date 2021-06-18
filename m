From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add option to notify users about channel updates
Date: Fri, 18 Jun 2021 16:25:44 +0000
Message-ID: <126987.rc654553938@nixpkgs.nixlore.dev>
In-Reply-To: <126987.patch.dcbaa2087017@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev> <126987.patch.dcbaa2087017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987#discussion_r654553938
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/notify-updates.nix b/nixos/modules/services/system/notify-updates.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +      channel = mkOption {
> +        type = types.str;
> +        example = "https://nixos.org/channels/nixos-unstable";
> +        description = ''
> +          The URI of the NixOS channel to use for checking updates.
> +        '';
> +      };

Consider also adding a `flake` option, to check for flake updates.
