From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.6.3 -> 0.6.4
Date: Sun, 28 May 2023 07:28:47 +0000
Message-ID: <234558.rc1208402211@nixpkgs.nixlore.dev>
In-Reply-To: <234558.patch.49754eb06b4a@nixpkgs.nixlore.dev>
References: <234558@nixpkgs.nixlore.dev> <234558.patch.49754eb06b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234558#discussion_r1208402211
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -12,7 +12,7 @@
>  }:
>  
>  stdenvNoCC.mkDerivation rec {
> -  version = "0.6.3";
> +  version = "bun-v0.6.4";

```suggestion
  version = "0.6.4";
```
`bun-v` is a prefix and should not be included in the version.
