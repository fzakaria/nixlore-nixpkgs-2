From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Mon, 18 Sep 2023 17:22:44 +0000
Message-ID: <255675.rc1329061529@nixpkgs.nixlore.dev>
In-Reply-To: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1329061529
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,78 @@
> [...]
> +          kdegraphics-thumbnailers
> +        ];
> +      '';
> +      description = lib.mdDoc ''
> +        Extra packages that enhance Dolphin's functionality.
> +
> +        These packages are not strictly needed to resolve any UI inconsistency,
> +        but are nice to have in most cases.

```suggestion
        These packages are not strictly required to have dolphin basically work,
        but add useful features such as thumbnails, network/device filesystem access,
        and similar. 
```
