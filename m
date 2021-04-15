From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.vim: init (moved from vim-utils.nix)
Date: Thu, 15 Apr 2021 08:26:47 +0000
Message-ID: <119467.rc613861415@nixpkgs.nixlore.dev>
In-Reply-To: <119467.rc613628259@nixpkgs.nixlore.dev>
References: <119467@nixpkgs.nixlore.dev> <119467.rc613628259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119467#discussion_r613861415
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/vim/configs.nix b/pkgs/test/vim/configs.nix
> @@ -0,0 +1,10 @@
> +# nix-instantiate --eval --strict . -A tests.vimConfigs
> +{ lib, pkgs }:

this file shoundlnt have been committed, it's not used, I've just removed it. thanks
