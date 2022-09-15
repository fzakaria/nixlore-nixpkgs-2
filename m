From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Thu, 15 Sep 2022 18:33:42 +0000
Message-ID: <190744.c1248458438@nixpkgs.nixlore.dev>
In-Reply-To: <190744@nixpkgs.nixlore.dev>
References: <190744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190744#issuecomment-1248458438
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for weeder and HLS seems to downgrade megaparsec for GHC < 9.0 as it seems to have introduced a `base >= 4.15` constraint.
