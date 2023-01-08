From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 08 Jan 2023 11:19:06 +0000
Message-ID: <209652.rc1064124808@nixpkgs.nixlore.dev>
In-Reply-To: <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1064124808
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, trivialBuild
> +, fetchFromGitHub
> +, python310Packages

Please use `python3` without minor qualifiers if that works.
