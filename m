From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Tue, 25 Apr 2023 09:57:42 +0000
Message-ID: <227288.c1521511555@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1521511555
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is less of a nightmare going forward if we not manually try to keep deprecated packages working unless we absolutely have to. Especially if they are only required by example binaries. I'm personally not convinced building examples is necessarily worth it in nixpkgs in the first place, they should at least use separate bin outputs to decrease download sizes for those that only depend on the library — Haskell binaries are quite big due to static linking.
