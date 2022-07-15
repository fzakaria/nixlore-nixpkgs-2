From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wootility: 3.5.12 -> 4.4.5
Date: Fri, 15 Jul 2022 09:23:16 +0000
Message-ID: <178119.rc921984269@nixpkgs.nixlore.dev>
In-Reply-To: <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
References: <178119@nixpkgs.nixlore.dev> <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178119#discussion_r921984269
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -1,12 +1,50 @@
> [...]
> +            ${pkgs.xboxdrv}/bin/xboxdrv --type xbox360 --device-by-id %I --silent --quiet \
> +              --detach-kernel-driver --mimic-xpad
> +          '';
> +        };
> +        unitConfig."StopWhenUnneeded" = true;
> +      };
> +    };
> +  }

```suggestion
  };
}
```
does not evaluate otherwise. how did you test this?
