From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ebuild-mode: switch to melpaBuild
Date: Fri, 08 Sep 2023 03:08:11 +0000
Message-ID: <252340.rc1319305303@nixpkgs.nixlore.dev>
In-Reply-To: <252340.rc1310276868@nixpkgs.nixlore.dev>
References: <252340@nixpkgs.nixlore.dev> <252340.rc1310276868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252340#discussion_r1319305303
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
> @@ -9,6 +9,14 @@ trivialBuild rec {
>      sha256 = "sha256-vJ+UlPMIuZ02da9R67wIq2dVaWElu/sYmWx2KgBQ9B8=";
>    };
>  
> +  commit = "not-used-but-has-to-be-set";

For now I will merge this, even not liking it.
