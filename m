From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Sun, 02 Aug 2020 01:35:02 +0000
Message-ID: <94291.rc464018525@nixpkgs.nixlore.dev>
In-Reply-To: <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464018525
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -170,6 +170,20 @@ in
> [...]
> +      ssh = {
> +        enable = mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = "Enable SSH feature.";
> +        };
> +
> +        sshPort = mkOption {

`sshPort` is redundant. Use `port`.
