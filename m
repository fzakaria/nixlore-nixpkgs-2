From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Wed, 17 Nov 2021 13:49:19 +0000
Message-ID: <145011.c971600068@nixpkgs.nixlore.dev>
In-Reply-To: <145011@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#issuecomment-971600068
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin: unneeded

Yes, unnecessary for the example at hand, but the intent of this documentation addition is to allow those who don't know Nix/NixOS that well to understand _what_ can be done _where_ in the configuration.

I'm not that comfortable with a stand-alone minimal-working-example documentation's example that _only_ shows pckage extensions.

Can you guys see no way of helping me realize this documentation in a way that doesn't make it (more) difficult for those who don't quite understand the difference between `/etc/nixos/configuration.nix` and `~/.config/nixpkgs/config.nix`?
Those who could benefit from understanding that it's okay to write `environment.systemPackages = [];` twice, because Nix is smart enough to combine/concatenate lists, and not overwrite?

Most importantly, those who may wonder why there's so many different ways of writing `<package>` in `environment.systemPackages`?
The idea behind adding `tree` and `fzf` was to show that its in _this list_ (which they most likely already have encountered) they also can write like above.
