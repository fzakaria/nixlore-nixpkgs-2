From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 22:52:49 +0000
Message-ID: <136615.rc706700883@nixpkgs.nixlore.dev>
In-Reply-To: <136615.patch.88842910b52c@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.patch.88842910b52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706700883
X-GitHub-Login: SuperSandro2000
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

```suggestion
  nvimWithLuaPackages = wrapNeovim2 "with-lua-packages" (makeNeovimConfig {
```
