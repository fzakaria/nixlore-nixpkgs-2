From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hercules CI updates
Date: Sun, 07 Mar 2021 17:54:11 +0000
Message-ID: <115330.rc589064855@nixpkgs.nixlore.dev>
In-Reply-To: <115330.patch.fdfbd17b7072@nixpkgs.nixlore.dev>
References: <115330@nixpkgs.nixlore.dev> <115330.patch.fdfbd17b7072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115330#discussion_r589064855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix b/pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "0v0r11jaav95im82if976256kncp0ji7nfdrlpbgmwxnkj1hxl48";
> +    rev = "f9d1242f9889d2e09ff852db9dc2d231d9a3e8d8";
> +    fetchSubmodules = true;
> +  };
> +  libraryHaskellDepends = [
> +    ansi-wl-pprint base process transformers transformers-compat
> +  ];
> +  testHaskellDepends = [ base QuickCheck ];

```suggestion
  };

  libraryHaskellDepends = [
    ansi-wl-pprint base process transformers transformers-compat
  ];

  testHaskellDepends = [ base QuickCheck ];
```
