From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs26: Drop unsupported package
Date: Wed, 03 Mar 2021 13:52:16 +0000
Message-ID: <114846.rc586433062@nixpkgs.nixlore.dev>
In-Reply-To: <114846.rc586376891@nixpkgs.nixlore.dev>
References: <114846@nixpkgs.nixlore.dev> <114846.rc586376891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114846#discussion_r586433062
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -166,9 +166,7 @@ mapAliases ({
>    emacsPackagesNgGen = emacsPackagesFor; # added 2018-08-18
>    emacsPackagesNgFor = emacsPackagesFor; # added 2019-08-07
>    emacsPackagesNg = emacs.pkgs; # added 2019-08-07
> -  emacs26Packages = emacs26.pkgs; # added 2020-12-18
>    emacs27Packages = emacs27.pkgs; # added 2020-12-18
> -  emacs26WithPackages = emacs26.pkgs.withPackages; # added 2020-12-18

What we've typically done in the past is to remove old dropped version specific attributes.
