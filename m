From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Fri, 07 Jul 2023 17:31:16 +0000
Message-ID: <241314.rc1256177508@nixpkgs.nixlore.dev>
In-Reply-To: <241314.rc1256081467@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev> <241314.rc1256081467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#discussion_r1256177508
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -85,6 +85,21 @@ in {
> [...]
>        };
> +
> +      ui = {
> +        enable = lib.mkEnableOption (lib.mdDoc ''
> +          Enables the (experimental) LXD UI.
> +        '');
> +
> +        package = mkOption {

Ok - cracked it. Fixed :)
