From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-posthocs: init at 0.7.0
Date: Wed, 20 Sep 2023 20:48:07 +0000
Message-ID: <256345.rc1332166187@nixpkgs.nixlore.dev>
In-Reply-To: <256345.rc1332165127@nixpkgs.nixlore.dev>
References: <256345@nixpkgs.nixlore.dev> <256345.rc1332165127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256345#discussion_r1332166187
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/seaborn-data/default.nix b/pkgs/tools/misc/seaborn-data/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    meta = with lib; {
> +      description = "Data repository for seaborn examples.";
> +      homepage = "https://github.com/mwaskom/seaborn-data";
> +      platforms = platforms.all;
> +      maintainers = with maintainers; [ mbalatsko ];
> +    };
> +  };
> +  makeNltkDataPackage = {pname, hash}:

if you will only ever need exercise, and that you don't think it will be used for any other package, it might be best to just make a single stdenNoCC derivation inside the scikit-postdoc package.
