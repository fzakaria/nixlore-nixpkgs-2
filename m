From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_qgis:_3.26.0_=E2=86=92_3.26.1,_qgis-ltr:_3.22.8?= =?utf-8?q?_=E2=86=92_3.22.9?=
Date: Mon, 18 Jul 2022 11:43:03 +0000
Message-ID: <181624.rc923272046@nixpkgs.nixlore.dev>
In-Reply-To: <181624.rc923253096@nixpkgs.nixlore.dev>
References: <181624@nixpkgs.nixlore.dev> <181624.rc923253096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181624#discussion_r923272046
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25526,6 +25519,38 @@ with pkgs;
>  
>    zuki-themes = callPackage ../data/themes/zuki { };
>  
> +  ### APPLICATIONS / GIS

Another example: https://github.com/NixOS/nixpkgs/pull/178376/commits/d35fc529cf09512aa28f0d78489e122350f20c53
I think it's inline with comment:
```
/* The top-level package collection of nixpkgs.
 * It is sorted by categories corresponding to the folder names in the /pkgs
 * folder. Inside the categories packages are roughly sorted by alphabet, but
 * strict sorting has been long lost due to merges. Please use the full-text
 * search of your editor. ;)
 * Hint: ### starts category names.
 */
```
Just a small step to improve structure.
