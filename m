From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 28 Feb 2022 12:01:50 +0000
Message-ID: <161788.rc815827769@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.c21720a46ecd@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.c21720a46ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r815827769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -155,8 +155,31 @@ in rec {
> [...]
> +            memorySize = 2048;
> +            emptyDiskImages = [ (8 * 1024) ];
> +          };
> +        }
> +      ];
> +    };
> +
> +

```suggestion

```
