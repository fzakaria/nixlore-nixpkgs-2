From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Sun, 18 Sep 2022 08:53:07 +0000
Message-ID: <189804.c1250224083@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1250224083
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I come from the linked issue above. I also used neovim nightly, though I used `github:neovim/neovim` rather than the overlay, since that's deprecated. Removing that and just using Nixpkgs' neovim results in an error that I believe is a home-manager thing, as it looks like I need to use `neovim-unwrapped` for it. But after removing that overlay, it seems to work perfectly, I suppose this is more of an issue with how the neovim flake works, maybe?
