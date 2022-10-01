From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:33:15 +0000
Message-ID: <193903.c1264367267@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264367267
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this is definitely how it's supposed to work. the buildVimPlugin function should take a name attribute, it will prefix name with vimPlugin- and make that the name in the drv.

It's the opposite throughout nixpkgs https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix#L12 and if you look at the git log, you will notice a big effort to use pname everywhere.

My question is how do you end up with a plugin that doesn't have a pname ? and why not add pname there ?
