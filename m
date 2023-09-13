From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_vendorSha256_=E2=86=92_vendorHash?=
Date: Wed, 13 Sep 2023 04:40:35 +0000
Message-ID: <254879.rc1323960484@nixpkgs.nixlore.dev>
In-Reply-To: <254879.rc1323956841@nixpkgs.nixlore.dev>
References: <254879@nixpkgs.nixlore.dev> <254879.rc1323956841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254879#discussion_r1323960484
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
> @@ -14,7 +14,7 @@ buildGoModule rec {
>      sha256 = "1py186hfy4p69wghqmbsyi1r3xvw1nyl55pz8f97a5qhmwxb3mwp";
>    };
>  
> -  vendorSha256 = "1y4v95z1ga111g3kdv5wvyikwifl25f36firf1i916rxli6f6g5i";
> +  vendorHash = "1y4v95z1ga111g3kdv5wvyikwifl25f36firf1i916rxli6f6g5i";

Managed to corrupt my .git, though detected all this cases with:

`git show HEAD | rg vendorHash | rg -v "(null|sha256)"`
