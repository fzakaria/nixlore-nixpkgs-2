From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: Add vim-addon-nix to show broken build
Date: Wed, 12 Jan 2022 09:30:24 +0000
Message-ID: <154560.rc782873364@nixpkgs.nixlore.dev>
In-Reply-To: <154560.rc782872831@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev> <154560.rc782872831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560#discussion_r782873364
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
> @@ -154,6 +154,16 @@ rec {
>      configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim ];

and rename to ` extraName = "-remote";`
