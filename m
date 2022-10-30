From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 19:29:38 +0000
Message-ID: <198606.rc1008914981@nixpkgs.nixlore.dev>
In-Reply-To: <198606.rc1008908587@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.rc1008908587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1008914981
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
> @@ -0,0 +1,18 @@
> +{ pkgs ? import ../../../../../.. { } }:

imo just running the script here is simpler as opposed to having to `nix run` and "compie" the script. this is also what the vim update script is doing atm
