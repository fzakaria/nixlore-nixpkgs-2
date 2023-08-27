From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Sun, 27 Aug 2023 16:12:18 +0000
Message-ID: <251796.rc1306689094@nixpkgs.nixlore.dev>
In-Reply-To: <251796.patch.21590ff50dbb@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.patch.21590ff50dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1306689094
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -18,20 +18,14 @@
> [...]
>    src = fetchurl {
>      url = "https://people.redhat.com/sgrubb/audit/audit-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-RuRrN2I8zgnm7hNOeNZor8NPThyHDIU+8S5BkweM/oc=";
> +    hash = "sha256-wLF5LR8KiMbxgocQUJy7mHBZ/GhxLJdmnKkOrhA9KH0=";
>    };
>  
> -  patches = [
> -    ./000-fix-static-attribute-malloc.diff

Merged with `v3.1.2`: https://github.com/linux-audit/audit-userspace/commit/e8c683b3ecef2d2d0908c5b8b22499c3206350b0
