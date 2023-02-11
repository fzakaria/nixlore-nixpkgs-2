From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.heystone: fix darwin dylibs
Date: Sat, 11 Feb 2023 09:35:22 +0000
Message-ID: <214680.c1426675765@nixpkgs.nixlore.dev>
In-Reply-To: <214680@nixpkgs.nixlore.dev>
References: <214680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214680#issuecomment-1426675765
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is that run not aarch64-darwin? It looks like the original Hydra logs were x86_64-darwin, which pass here

Ah, I see.  I think I was getting confused.

It looks like my original commit did fix this on `x86_64-darwin`, which is what you were originally asking about, right?  I've taken just that commit and rebased it on `haskell-updates` in this PR as 8c3d7d94062.

This should hopefully be ready to merge in?  Maybe someone from @NixOS/darwin-maintainers could take a quick look and give a thumbs up.
