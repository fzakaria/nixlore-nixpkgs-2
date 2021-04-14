From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.vim: init (moved from vim-utils.nix)
Date: Wed, 14 Apr 2021 22:31:25 +0000
Message-ID: <119467.rc613628259@nixpkgs.nixlore.dev>
In-Reply-To: <119467.patch.d9ce0277aa9a@nixpkgs.nixlore.dev>
References: <119467@nixpkgs.nixlore.dev> <119467.patch.d9ce0277aa9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119467#discussion_r613628259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/vim/configs.nix b/pkgs/test/vim/configs.nix
> @@ -0,0 +1,10 @@
> +# nix-instantiate --eval --strict . -A tests.vimConfigs
> +{ lib, pkgs }:

pkgs is unused, right?
