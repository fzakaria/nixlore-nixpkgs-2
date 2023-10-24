From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Tue, 24 Oct 2023 15:42:07 +0000
Message-ID: <222907.c1777512178@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1777512178
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have an entry saying that neovim now defaults to init.lua in nixos/doc/manual/release-notes/rl-2311.section.md

Also the tests need updating
```
nix-build -A neovim.tests
```
I would recommand changing the configuration to lua, that's probably the most straightforward.
