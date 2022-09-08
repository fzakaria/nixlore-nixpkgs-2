From: "TWal" <TWal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Thu, 08 Sep 2022 09:18:28 +0000
Message-ID: <190181.rc965712610@nixpkgs.nixlore.dev>
In-Reply-To: <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r965712610
X-GitHub-Login: TWal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage.nix b/nixos/tests/garage.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +
> +  nodes = {
> +    single_node = mkNode { replicationMode = "none"; };
> +    node1 = mkNode { replicationMode = 3; };
> +    node2 = mkNode { replicationMode = 3; };
> +    node3 = mkNode { replicationMode = 3; };
> +    node4 = mkNode { replicationMOde = 3; };

```suggestion
    node4 = mkNode { replicationMode = 3; };
```
