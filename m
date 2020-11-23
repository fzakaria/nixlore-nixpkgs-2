From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32
Date: Mon, 23 Nov 2020 17:34:16 +0000
Message-ID: <104683.c732312846@nixpkgs.nixlore.dev>
In-Reply-To: <104683@nixpkgs.nixlore.dev>
References: <104683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104683#issuecomment-732312846
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don‘t feel really to qualified to judge this PR, but maybe you could be slightly more verbose in your commit message? e.g. which ghc version does not evaluate? (I know that it is derivable from the context, but I think it would make it easier to see what's going on at a glimpse.

Also "evaluate" in nix context normally means, that the nix code does not produce a valid nix-derivation. Is that what you mean? If yes could maybe give a link to what fails? Or is the problem building the derivation?
