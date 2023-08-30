From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ebuild-mode: switch to melpaBuild
Date: Wed, 30 Aug 2023 13:28:41 +0000
Message-ID: <252340.rc1310284264@nixpkgs.nixlore.dev>
In-Reply-To: <252340.rc1310276868@nixpkgs.nixlore.dev>
References: <252340@nixpkgs.nixlore.dev> <252340.rc1310276868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252340#discussion_r1310284264
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
> @@ -9,6 +9,14 @@ trivialBuild rec {
>      sha256 = "sha256-vJ+UlPMIuZ02da9R67wIq2dVaWElu/sYmWx2KgBQ9B8=";
>    };
>  
> +  commit = "not-used-but-has-to-be-set";

Why bother?  It builds fine. :)

Is [r-ryantm](https://github.com/r-ryantm) able to update `commit` for this package?
