From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Sat, 01 Jan 2022 01:15:41 +0000
Message-ID: <148629.rc777070884@nixpkgs.nixlore.dev>
In-Reply-To: <148629.patch.25f072d36897@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev> <148629.patch.25f072d36897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629#discussion_r777070884
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -3316,6 +3316,9 @@ broken-packages:
>    - NaturalSort
>    - naver-translate
>    - nbt
> +  # ncurses was not updated since 2016, needs a port to ncurses-6.3
> +  # upstream: https://github.com/NixOS/nixpkgs/pull/148629

Unfortunately we don't allow comments in this file.

```suggestion
```
