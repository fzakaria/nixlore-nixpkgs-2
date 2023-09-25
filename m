From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Mon, 25 Sep 2023 18:30:11 +0000
Message-ID: <257063.rc1336251817@nixpkgs.nixlore.dev>
In-Reply-To: <257063.rc1335239863@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.rc1335239863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1336251817
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> +{ fd
> +, fetchFromGitHub
> +, fzf
> +, git
> +, lib
> +, makeWrapper
> +, neovim

I don't think neovim needs to be overridable here, which is why I suggested `neovim-unwrapped` (it doesn't have a wrapper script). But it doesn't really matter.
