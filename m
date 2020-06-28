From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vim-language-server: init at 2.1.0
Date: Sun, 28 Jun 2020 11:19:01 +0000
Message-ID: <91142.r438770752@nixpkgs.nixlore.dev>
In-Reply-To: <91142@nixpkgs.nixlore.dev>
References: <91142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91142#pullrequestreview-438770752
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leungbk Nice addition! I was just looking to use this myself and noticed it was missing.

The changes (besides conflicts) look good to me. I built it from your branch and tried it out in vim with [LanguageClient-neovim](https://github.com/autozimu/LanguageClient-neovim) - `let g:LanguageClient_serverCommands.vim = ['/nix/store/.../vim-language-server', '--stdio']` - and it works :-)

@calbrecht I haven't reviewed any PRs yet in nixpkgs, but I'd like to start. Since you are the suggested reviewer, is there anything else to be checked usually? I did read [the relevant documentation](https://nixos.org/nixpkgs/manual/#chap-reviewing-contributions), but I'm not clear on how one should review changes in `node-packages.nix` or similar, to ensure that the appropriate generated changes are present and haven't been tinkered with or done erroneously.
