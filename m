From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bees: 0.6.2 -> 0.6.3
Date: Mon, 12 Oct 2020 14:31:39 +0000
Message-ID: <100257.rc503336767@nixpkgs.nixlore.dev>
In-Reply-To: <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev> <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257#discussion_r503336767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -13,7 +13,7 @@ let
>        owner = "Zygo";
>        repo = "bees";
>        rev = "v${version}";
> -      inherit sha256;
> +      inherit hash;

```suggestion
      sha256 = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";
```
