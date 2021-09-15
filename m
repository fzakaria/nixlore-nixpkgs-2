From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Wed, 15 Sep 2021 15:12:47 +0000
Message-ID: <136429.c920110476@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-920110476
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good for you. I will add the test nevertheless and if there is another vim-plug user that has a similar problem, hopefully we can reproduce the issue and I can fix this.

@midchildan nix-env is full of issues and there are dozens of better ways to do this, you can write the path to the nix store directly, you can wrap neovim to see the different binaries, you can generate a packdir via nix and reference it, sometimes configure the plugins to specify a binary, I dont think your usecase should influence the simplification I've made here. This is part of an attempt to automatically hande dependencies of lua plugins in nix.
