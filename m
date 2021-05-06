From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petrinizer: fix build
Date: Thu, 06 May 2021 08:48:29 +0000
Message-ID: <121830.c833351699@nixpkgs.nixlore.dev>
In-Reply-To: <121830@nixpkgs.nixlore.dev>
References: <121830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121830#issuecomment-833351699
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it would be nice if we could move pkgs/applications/science/logic/petrinizer/default.nix to one of our non-hackage-packages in pkgs/development/haskell-modules/non-hackage-packages.nix, but that's probably too much work for this PR.

I'm not sure if we really want that, but given that the packages outside of `pkgs/development/haskell-modules` are not really maintained for the most part we may want to do that at some point.

Nevertheless, I'd like to do that in a PR which does all of those cleanups at once.
