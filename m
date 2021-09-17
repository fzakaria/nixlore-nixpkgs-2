From: "SenchoPens" <SenchoPens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coc-nvim (and other plugins in NeoVim) not working after latest update on unstable
Date: Fri, 17 Sep 2021 02:00:43 +0000
Message-ID: <138084.c921395307@nixpkgs.nixlore.dev>
In-Reply-To: <138084@nixpkgs.nixlore.dev>
References: <138084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138084#issuecomment-921395307
X-GitHub-Login: SenchoPens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, have the same issue. I use nixpkgs and home-manager following the 21.05 branches, also I have nixpkgs-unstable as an overlay, which I use as a source of all vim plugins I use in my NeoVim config, except `jabs` and `lualine`, which I build with `vimUtils.buildVimPlugin`. 3 hours ago I updated all of the inputs of my flake config. After the update, all of the plugins, except `jabs` and `lualine`, disappeard from NeoVim runtime path. Then I switched to stable nixpkgs as the plugin source, and they appeared again.
