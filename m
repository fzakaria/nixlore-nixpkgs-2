From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 09 Feb 2023 22:12:25 +0000
Message-ID: <215330.c1424903744@nixpkgs.nixlore.dev>
In-Reply-To: <215330@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#issuecomment-1424903744
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@soywod See `pkgs/applications/editors/vim/plugins/`. I believe the route to go would be to: remove the `https://git.sr.ht/~soywod/himalaya-vim,,` plugin from `vim-plugin-names`, and move it to manually bump via `overrides.nix`. (an example would be `LanguageClient-neovim`).
