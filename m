From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Elisp updates
Date: Sun, 11 Jun 2023 16:02:11 +0000
Message-ID: <237125.rc1225856372@nixpkgs.nixlore.dev>
In-Reply-To: <237125.patch.8b7ee29f38c2@nixpkgs.nixlore.dev>
References: <237125@nixpkgs.nixlore.dev> <237125.patch.8b7ee29f38c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237125#discussion_r1225856372
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
> @@ -4,13 +4,13 @@
>  , emacs
>  }:
>  
> -trivialBuild rec {
> +trivialBuild {

`melpaBuild` is better because it handles a multi-file package better.  See https://www.gnu.org/software/emacs/manual/html_node/elisp/Multi_002dfile-Packages.html
