From: "tmillr" <tmillr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Tue, 08 Aug 2023 00:10:50 +0000
Message-ID: <229275.c1668729171@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1668729171
X-GitHub-Login: tmillr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would say let the darwin build of neovim-nightly rot if nobody complains about it.
> 
> I will complain about it 🙃

👍 As a nix, macOS, and neovim user, I'd like to see this fixed as well. I'm currently unable to use a neovim nightly build as part of my nix setup. Plus it sounds like someone is going to have to fix it eventually anyway (e.g. before nvim v0.9.2 or v0.10), otherwise the standard nix build/install of neovim will fail completely on darwin?

I'd attempt a fix but I don't know much/enough about cmake and c compiler/linker flags (plus not an expert on nix's build system).
