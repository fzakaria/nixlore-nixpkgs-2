From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimiv-qt: fix for wayland (trivial)
Date: Thu, 13 Jul 2023 19:23:56 +0000
Message-ID: <243299.c1634776537@nixpkgs.nixlore.dev>
In-Reply-To: <243299@nixpkgs.nixlore.dev>
References: <243299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243299#issuecomment-1634776537
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > commit msg is wrong
> 
> The commit is intended to make this package work on `wayland`, which it didn't before, so I figured "fix for wayland" pretty much sums it up, but please enlighten me?

Your pull request title is correct but the commit message isn't
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes

It is important that the commit message includes the attribute you're touching, otherwise ofborg(our ci) won't build the package
https://github.com/NixOS/ofborg#automatic-building
