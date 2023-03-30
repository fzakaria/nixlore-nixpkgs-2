From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 11:14:00 +0000
Message-ID: <223749.rc1153103821@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1153103821
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,161 @@
> [...]
> +      default = true;
> +      description = mdDoc "Enable encryption of gossip traffic.";
> +    };
> +    gossipSecretFile = mkOption {
> +      type = types.nullOr types.str;
> +      description = mdDoc ''
> +        File containing the shared secret key to use for gossip encryption.
> +        Required if `enableGossipEncription` is set.

```suggestion
        Required if `enableGossipEncryption` is set.
```
