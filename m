From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sun, 25 Sep 2022 22:45:40 +0000
Message-ID: <192273.c1257295409@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1257295409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never really understood why cabal allows upper bounds on dependency versions.  I guess this is because it has no way to encode "maximum version known to work"?  It would be neat if there were a dependency manager which could express that concept without introducing full-on lockfiles.
