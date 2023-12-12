From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:46:06 +0000
Message-ID: <232490.rc1424016816@nixpkgs.nixlore.dev>
In-Reply-To: <232490.rc1369316686@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.rc1369316686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1424016816
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmeta.nix b/nixos/modules/services/networking/netmeta.nix
> @@ -0,0 +1,229 @@
> [...]
> +      enable = mkEnableOption (lib.mdDoc "netmeta");
> +
> +      settings = mkOption {
> +        type = types.attrs;
> +        default = {};
> +        description = lib.mdDoc ''
> +          Additional settings for NetMeta.
> +          Check [config.cue](https://github.com/monogon-dev/NetMeta/blob/8c5f861d89903d858b7266187e703f3d20ea4c07/deploy/single-node/config.cue) for all available settings.

Done
