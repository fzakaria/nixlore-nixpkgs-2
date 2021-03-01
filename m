From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Mon, 01 Mar 2021 17:49:55 +0000
Message-ID: <100871.rc584924741@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r584924741
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,115 @@
> [...]
> +        type = types.str;
> +        default = "ipfs";
> +        description = "Group under which the ipfs-cluster daemon runs.";
> +      };
> +
> +      consensus = mkOption {
> +        type = types.enum [ "raft" "crdt" ];
> +        description = "Consensus protocol - 'raft' or 'crdt'.";

Perhaps add a link to the [docs](https://cluster.ipfs.io/documentation/guides/consensus/) explaining the difference between the two.
