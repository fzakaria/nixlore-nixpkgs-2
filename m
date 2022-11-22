From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression of revisionWithDefault from lib/trivial.nix
Date: Tue, 22 Nov 2022 12:22:36 +0000
Message-ID: <202244.c1323583275@nixpkgs.nixlore.dev>
In-Reply-To: <202244@nixpkgs.nixlore.dev>
References: <202244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202244#issuecomment-1323583275
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe it's because instead of using a submodule i symlinked nixpkgs to nix/nixos-unstable because my internet is slow

Do you have flakes enabled? Because I don't. I use stable nix. I would think it's way more likely to be related to that.

> could you try copying/symlinking the nixpkgs repo to nix/nixos-unstable and see if that gives the same error

Interesting idea, I've just tried to rename the directory with the submodule and symlink to a clone of nixpkgs where I had checked out the same commit as I tried inside of the submodule. And that did work.
