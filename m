From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 23:11:55 +0000
Message-ID: <136615.rc706702606@nixpkgs.nixlore.dev>
In-Reply-To: <136615.rc706700883@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.rc706700883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706702606
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
> @@ -133,14 +133,15 @@ rec {
>      configure.pathogen.pluginNames = [ "vim-nix" ];
>    };
>  
> -  nvimWithLuaPackages = wrapNeovim2 "with-lua-packages" (makeNeovimConfig {
> +  nvimWithLuaPackages = wrapNeovim2 "-with-lua-packages" (makeNeovimConfig {

 the original commiter asked me to do the change after I had done it myself to keep all tests consistent.
