From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: Add port forwarding options
Date: Sat, 20 Feb 2021 05:09:39 +0000
Message-ID: <113714.rc579597483@nixpkgs.nixlore.dev>
In-Reply-To: <113714.patch.be9d37e2f083@nixpkgs.nixlore.dev>
References: <113714@nixpkgs.nixlore.dev> <113714.patch.be9d37e2f083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113714#discussion_r579597483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -5,7 +5,25 @@ with lib;
> [...]
> +      '';
> +    };
> +
> +    dedicatedServer.openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +          Open ports in the firewall for Source Dedicated Server.

```suggestion
        Open ports in the firewall for Source Dedicated Server.
```
