From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [wip] create maintainers/categories-set.nix
Date: Thu, 10 Aug 2023 17:06:12 +0000
Message-ID: <230439.c1673593141@nixpkgs.nixlore.dev>
In-Reply-To: <230439@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439#issuecomment-1673593141
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest, then, to never fill the "transitive closure" of every category, in the sense of e.g. `assembler.relatedCategories` is not filled with `compiler.relatedCategories`.
