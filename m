From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Wed, 05 Oct 2022 02:23:16 +0000
Message-ID: <193903.c1267831371@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1267831371
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a repo to provide neovim with my favourite plugins. The flake for plugins itself uses nixpkgs fork so it wasn't broken, but it was broken when referenced from other nixpkgs instance.
https://github.com/aiotter/neovim/blob/master/sources/flake.nix
