From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Tue, 04 Oct 2022 20:42:41 +0000
Message-ID: <193903.c1267554372@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1267554372
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this upsetted more people than I anticipated so I'll just merge this quickfix  https://github.com/NixOS/nixpkgs/pull/194483 so that we can find a solution in a less stressful context.

> Just to let you know, it broke my 18 private neovim plugins.

I was more thinking in terms of user then ^^ so I am curious how do you define these plugins ? do you use the manual recommendation with an out of tree vimPlugins overlay (I guess not since that uses pname) or flake inputs ? is this public somewhere ?
