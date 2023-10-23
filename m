From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Mon, 23 Oct 2023 22:16:13 +0000
Message-ID: <232490.rc1369316686@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.c08fa67940eb@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.c08fa67940eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1369316686
X-GitHub-Login: leoluk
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

Perhaps add a note that most settings here won't actually do anything, or users will get confused about it?
