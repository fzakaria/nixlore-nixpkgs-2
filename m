From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sun, 25 Dec 2022 15:04:07 +0000
Message-ID: <161815.rc1056965382@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1055666494@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1055666494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1056965382
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -106,14 +132,13 @@ in
> [...]
> -            <manvolnum>8</manvolnum></citerefentry>.
> -          '';
> +        settings = mkOption {
> +          type = types.submodule {
> +            freeformType = settingsFormat.type;
> +
> +            options = {};
> +          };

fixed
