From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Wed, 27 Jan 2021 10:35:43 +0000
Message-ID: <110837.c768193904@nixpkgs.nixlore.dev>
In-Reply-To: <110837@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#issuecomment-768193904
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why duplicate everything instead of an override with just treesitter ?
> 
> I am on the fence for this one. I've wanted to provide a neovim nightly in nixpkgs for a long time but was afraid it would be rejected (for valid reasons: if everyone starts packaging a pseudo-nigthly for its software, it can get out of hands). Instead I've added a flake to neovim so that one can install a true nightly via flakes see [nixos.wiki/wiki/Neovim](https://nixos.wiki/wiki/Neovim) for doc.
> 
> As a datapoint, I hope we can release 0.5 in Ferbuary and no later than March so there is not long to wait.

I agree as well and that is also why I don't want to include a nightly in Nixpkgs.
I will revert the PR to it's original state (draft simply updating the version to `0.5.0`)
