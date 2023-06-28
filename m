From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Wed, 28 Jun 2023 05:45:32 +0000
Message-ID: <237856.c1610776361@nixpkgs.nixlore.dev>
In-Reply-To: <237856@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856#issuecomment-1610776361
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having said that `wineWowPackages.waylandFull.stdenv.cc.cc` (a dependency of `wineWowPackages.waylandFull`) somehoow fails to build for me now.

Yeah, I'm seeing this too.  Investigating.

Note: this is `multiStdenv.cc.cc`.

.. which is `gcc_multi.cc`
