From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Tue, 01 Dec 2020 18:33:11 +0000
Message-ID: <93365.rc533633390@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r533633390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +with stdenv;
> +let
> +  format = formats.toml {};
> +  vim-customized = vim_configurable.customize {
> +    name = "vim";
> +    # Not clear at the moment how to import plugins such that
> +    # SpaceVim finds them and does not auto download them to
> +    # ~/.cache/vimfiles/repos

Is there an upstream issue about this? Can you link it/create it? It should probably respect XDG_something.
