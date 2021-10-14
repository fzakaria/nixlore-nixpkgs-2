From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnping: init at 2021-04-04
Date: Thu, 14 Oct 2021 14:47:00 +0000
Message-ID: <135026.rc729060798@nixpkgs.nixlore.dev>
In-Reply-To: <135026.patch.2ba28b7226d7@nixpkgs.nixlore.dev>
References: <135026@nixpkgs.nixlore.dev> <135026.patch.2ba28b7226d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135026#discussion_r729060798
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cnping.nix b/nixos/modules/programs/cnping.nix
> @@ -0,0 +1,27 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to configure a setcap wrapper for cnping.
> +        '';
> +      };
> +    };
> +  };

Maybe just

```nix
enable = mkEnableOption "installing a setcap wrapper for cnping";
```
