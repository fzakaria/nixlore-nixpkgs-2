From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:04:24 +0000
Message-ID: <171949.rc939703079@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939703079
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -0,0 +1,200 @@
> [...]
> +        "hbase.regionserver.ipc.address" = "0.0.0.0";
> +        "hbase.master.ipc.address" = "0.0.0.0";
> +        "hbase.master.info.bindAddress" = "0.0.0.0";
> +        "hbase.regionserver.info.bindAddress" = "0.0.0.0";
> +
> +        "hbase.cluster.distributed" = "true";
> +      };
> +      type = types.attrsOf types.anything;

can this use anything other than `anything`?
