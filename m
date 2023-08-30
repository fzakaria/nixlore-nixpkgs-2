From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ebuild-mode: switch to melpaBuild
Date: Wed, 30 Aug 2023 13:23:52 +0000
Message-ID: <252340.rc1310276868@nixpkgs.nixlore.dev>
In-Reply-To: <252340.patch.a1244e36f9e4@nixpkgs.nixlore.dev>
References: <252340@nixpkgs.nixlore.dev> <252340.patch.a1244e36f9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252340#discussion_r1310276868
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

```suggestion
  commit = "ef0991c2f0c385df5bbefbb2405f7873055556bc";
```

From their site:

https://gitweb.gentoo.org/proj/ebuild-mode.git/commit/?h=ebuild-mode-1.65
