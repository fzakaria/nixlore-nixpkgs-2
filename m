From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.mkDerivation: make work in pkgsCross.ghcjs
Date: Thu, 05 Jan 2023 14:48:50 +0000
Message-ID: <209043.c1372314259@nixpkgs.nixlore.dev>
In-Reply-To: <209043@nixpkgs.nixlore.dev>
References: <209043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209043#issuecomment-1372314259
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross target is literally called `js-unknown-ghcjs` upstream, so it is already named. I think since GHCJS will just go away now (it's already hard to get to work), it's not going to be very confusing.
