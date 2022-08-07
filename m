From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:39:38 +0000
Message-ID: <171949.rc939706845@nixpkgs.nixlore.dev>
In-Reply-To: <171949.rc939702879@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.rc939702879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939706845
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hadoop/hbase.nix b/nixos/tests/hadoop/hbase.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +    defOpts = {
> +      enable = true;
> +      openFirewall = true;
> +    };
> +    zookeeperQuorum = "zookeeper";
> +    in {
> +    zookeeper = { ... }: {

`in {` had the wrong indentation there. As for the indentation style you suggest, I'd rather shift the one line with "in" back a level than indent everything by one for a convention that doesn't seem to be uniformly followed.
