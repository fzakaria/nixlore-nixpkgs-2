From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 07:19:35 +0000
Message-ID: <223749.rc1152834259@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152834259
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,140 @@
> [...]
> +    interface = mkOption {
> +      type = types.str;
> +      description = mdDoc "Wireguard interface to manage (it is NOT created by wgautomesh, you should use another NixOS directive to create it such as `networking.wireguard.interfaces.wg0 = {...};`)";
> +      example = "wg0";
> +    };
> +    gossipPort = mkOption {
> +      type = types.port;
> +      description = mdDoc "wgautomesh gossip port, this MUST be the same number on all nodes in the wgautomesh network";

```suggestion
      description = mdDoc "wgautomesh gossip port, this MUST be the same number on all nodes in the wgautomesh network.";
```

Same for other descriptions.
