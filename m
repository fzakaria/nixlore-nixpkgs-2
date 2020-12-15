From: "samb96" <samb96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.galaxyline-nvim: init at 2020-12-14
Date: Tue, 15 Dec 2020 15:09:57 +0000
Message-ID: <106931.c745354272@nixpkgs.nixlore.dev>
In-Reply-To: <106931@nixpkgs.nixlore.dev>
References: <106931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106931#issuecomment-745354272
X-GitHub-Login: samb96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The adapted version of your expression does succeed to build. It does give give an error message when I start neovim. I'll include the error message, but I doubt its an issue on your end.

As for the OfBorg failure, its not an issue on your end. At the time you submitted your pull request there was a typo in an attribute name in nixpkgs master. For a period of ~3 hours all OfBorg checks failed.

Here's the error message I got when starting neovim:

```
Error detected while processing /nix/store/912h46nwyksdvlv3mqbwx1z63y1i5b96-vimplugin-galaxyline-nvim-2020-12-14/share/vim-plugins/galaxyline-nvim/plugin/galaxyline.vim:
line   15:
E5108: Error executing lua vim.lua:267: module 'vim.uri' not found:
        no field package.preload['vim.uri']
        no file './vim/uri.lua'
        no file '/nix/store/62h7raxpscqaq0fzqzjk0dbgsr4njxij-luajit-2.1.0-2020-09-30/share/luajit-2.1.0-beta3/vim/uri.lua'
        no file '/usr/local/share/lua/5.1/vim/uri.lua'
        no file '/usr/local/share/lua/5.1/vim/uri/init.lua'
        no file '/nix/store/62h7raxpscqaq0fzqzjk0dbgsr4njxij-luajit-2.1.0-2020-09-30/share/lua/5.1/vim/uri.lua'
        no file '/nix/store/62h7raxpscqaq0fzqzjk0dbgsr4njxij-luajit-2.1.0-2020-09-30/share/lua/5.1/vim/uri/init.lua'
        no file './vim/uri.so'
        no file '/usr/local/lib/lua/5.1/vim/uri.so'
        no file '/nix/store/62h7raxpscqaq0fzqzjk0dbgsr4njxij-luajit-2.1.0-2020-09-30/lib/lua/5.1/vim/uri.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
        no file './vim.so'
        no file '/usr/local/lib/lua/5.1/vim.so'
        no file '/nix/store/62h7raxpscqaq0fzqzjk0dbgsr4njxij-luajit-2.1.0-2020-09-30/lib/lua/5.1/vim.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
```
