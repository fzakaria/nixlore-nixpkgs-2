From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Thu, 28 Sep 2023 22:52:08 +0000
Message-ID: <257063.rc1340730992@nixpkgs.nixlore.dev>
In-Reply-To: <257063.rc1339544226@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.rc1339544226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1340730992
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +, fetchFromGitHub
> +, fzf
> +, git
> +, lib
> +, makeWrapper
> +, neovim
> +, nodePackages
> +, python311

You could just use `python3` instead, which, as @kirillrdy said was recently updated to be "pointing" at python 3.11, and will also be pointing to up-to-date python versions in the future, making maintenance of lunarvim easier.
