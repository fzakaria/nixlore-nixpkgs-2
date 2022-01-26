From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Wed, 26 Jan 2022 14:10:41 +0000
Message-ID: <155688.c1022232885@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1022232885
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why isn't it the default that such changes are also tested against all other relevant architectures before merging it into master? (darwin in this particular situation)
I appreciate the quick fix, but since hydra's build is [currently stuck](https://status.nixos.org/) it will probably take some time till the fix is online and I'm thinking this could have been avoided in the first place.😐
