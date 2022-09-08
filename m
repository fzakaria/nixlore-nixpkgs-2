From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacsPackages.yes-no: init at 2017-10-01
Date: Thu, 08 Sep 2022 02:44:04 +0000
Message-ID: <190159.rc965452148@nixpkgs.nixlore.dev>
In-Reply-To: <190159.patch.c5f6fd74daac@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev> <190159.patch.c5f6fd74daac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159#discussion_r965452148
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -232,6 +232,8 @@
>    tree-sitter-langs = callPackage ./tree-sitter-langs { final = self; };
>    tsc = callPackage ./tsc { };
>  
> +  yes-no = callPackage ./yes-no { };

EmacsWiki codes are basically unmaintained. Why should we include this?
