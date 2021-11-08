From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add option allowDiscards
Date: Mon, 08 Nov 2021 14:45:36 +0000
Message-ID: <145050.rc744793039@nixpkgs.nixlore.dev>
In-Reply-To: <145050.patch.8a3a429da6c1@nixpkgs.nixlore.dev>
References: <145050@nixpkgs.nixlore.dev> <145050.patch.8a3a429da6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145050#discussion_r744793039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -47,6 +47,16 @@ let
> [...]
> +        description = ''
> +          Whether to allow TRIM requests to the underlying device. This option
> +          has security implications; please read the LUKS documentation before
> +          activating it.
> +        '';
> +      };
> +
>      };

```suggestion
      };
    };
```
