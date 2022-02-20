From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs: drop
Date: Sun, 20 Feb 2022 17:36:54 +0000
Message-ID: <161081.rc810659556@nixpkgs.nixlore.dev>
In-Reply-To: <161081.patch.bd76a1edbc5d@nixpkgs.nixlore.dev>
References: <161081@nixpkgs.nixlore.dev> <161081.patch.bd76a1edbc5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161081#discussion_r810659556
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15357,8 +15357,6 @@ with pkgs;
>  
>    pgcli = pkgs.python3Packages.pgcli;
>  
> -  phantomjs = callPackage ../development/tools/phantomjs { };
> -
>    phantomjs2 = libsForQt514.callPackage ../development/tools/phantomjs2 { };

how about phantomjs2? 
the npm site says its been deprecated
https://www.npmjs.com/package/phantomjs2
