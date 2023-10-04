From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.4 -> 1.0.6
Date: Wed, 04 Oct 2023 19:07:03 +0000
Message-ID: <258794.rc1346338318@nixpkgs.nixlore.dev>
In-Reply-To: <258794.rc1346306158@nixpkgs.nixlore.dev>
References: <258794@nixpkgs.nixlore.dev> <258794.rc1346306158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258794#discussion_r1346338318
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
> @@ -13,7 +13,7 @@ in
>        owner = "goatcorp";
>        repo = "XIVLauncher.Core";
>        inherit rev;
> -      hash = "sha256-HbOo1aCBYnLXI2QZEBSRQNchHD2/fo50M2ZnIXkRn6Y=";
> +      hash = "sha256-nGCaVALgx3wNLgy77dxc7Am3zZjmi10kqSEhZi/WFyA=";

that's not the hash I get fwiw:

```console
$ nix-prefetch-github goatcorp XIVLauncher.Core --rev 1.0.6
{
    "owner": "goatcorp",
    "repo": "XIVLauncher.Core",
    "rev": "072aca4db439749e92fb189a2f762c57410fdda8",
    "hash": "sha256-NpdaPntaLrxf+4BH1d7kvDmjAuYqQJsTB+QHBDCm5fU="
}
```
