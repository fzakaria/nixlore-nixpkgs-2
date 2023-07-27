From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Thu, 27 Jul 2023 03:05:21 +0000
Message-ID: <245476.rc1275682100@nixpkgs.nixlore.dev>
In-Reply-To: <245476.patch.1a5e7012a09b@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev> <245476.patch.1a5e7012a09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1275682100
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -411,6 +411,8 @@ with pkgs;
>  
>    catatonit = callPackage ../applications/virtualization/catatonit { };
>  
> +  catppuccin-catwalk = with python3Packages; toPythonApplication catppuccin-catwalk;

```suggestion
  catppuccin-catwalk = callPackage ../development/tools/misc/catppuccin-catwalk { };
```
I'm not sure if this is the right place, but please move it from python-module.
