From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: fix or enable darwin build for many packages
Date: Wed, 03 Mar 2021 13:59:16 +0000
Message-ID: <114976.rc586438523@nixpkgs.nixlore.dev>
In-Reply-To: <114976.patch.c47331a6c0b1@nixpkgs.nixlore.dev>
References: <114976@nixpkgs.nixlore.dev> <114976.patch.c47331a6c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114976#discussion_r586438523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/serpent/default.nix b/pkgs/development/compilers/serpent/default.nix
> @@ -33,6 +37,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/ethereum/wiki/wiki/Serpent";
>      license = with licenses; [ wtfpl ];
>      maintainers = with maintainers; [ chris-martin ];
> -    platforms = with platforms; linux;
> +    platforms = with platforms; all;

```suggestion
    platforms = platforms.all;
```
