From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_vendorSha256_=E2=86=92_vendorHash?=
Date: Wed, 13 Sep 2023 04:32:22 +0000
Message-ID: <254879.rc1323956841@nixpkgs.nixlore.dev>
In-Reply-To: <254879@nixpkgs.nixlore.dev>
References: <254879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254879#discussion_r1323956841
X-GitHub-Login: dotlambda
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

This won't work.
