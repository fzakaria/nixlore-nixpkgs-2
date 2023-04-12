From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Wed, 12 Apr 2023 21:38:02 +0000
Message-ID: <223164.rc1164677582@nixpkgs.nixlore.dev>
In-Reply-To: <223164.rc1161949019@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.rc1161949019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1164677582
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/get-plugins.nix b/pkgs/applications/editors/vim/plugins/get-plugins.nix
> @@ -0,0 +1,20 @@
> +with import <localpkgs> {};
> +let
> +  inherit (vimUtils.override {inherit vim;}) buildVimPluginFrom2Nix;
> +  inherit (neovimUtils) buildNeovimPluginFrom2Nix;
> +
> +  generated = callPackage ./pkgs/applications/editors/vim/plugins/generated.nix {

it didn't I just fixed it.
