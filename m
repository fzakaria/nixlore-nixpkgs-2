From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] vimPlugins.cmp-*: Init
Date: Mon, 13 Jun 2022 21:38:47 +0000
Message-ID: <172862.c1154465310@nixpkgs.nixlore.dev>
In-Reply-To: <172862@nixpkgs.nixlore.dev>
References: <172862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172862#issuecomment-1154465310
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review pr 172862` and hit:
```
error: undefined variable 'neosnippet'

       at /home/teto/.cache/nixpkgs-review/pr-172862/nixpkgs/pkgs/applications/editors/vim/plugins/overrides.nix:187:42:

          186|   cmp-neosnippet = super.cmp-neosnippet.overrideAttrs (old: {
          187|     dependencies = with self; [ nvim-cmp neosnippet ];
             |                                          ^
          188|   });
(use '--show-trace' to show detailed location information)
```
