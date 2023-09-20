From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-posthocs: init at 0.7.0
Date: Wed, 20 Sep 2023 20:46:56 +0000
Message-ID: <256345.rc1332165127@nixpkgs.nixlore.dev>
In-Reply-To: <256345.patch.035c3a97c62e@nixpkgs.nixlore.dev>
References: <256345@nixpkgs.nixlore.dev> <256345.patch.035c3a97c62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256345#discussion_r1332165127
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

maybe change the name to makeSeabornDataPackage ?

also I just to make sure, this dataset is actually going to be used for another package you want to package later, right ?
And there will be a need to package several datasets in this repo, correct ?
briefly looking at the repo, it said it just contained examples.
