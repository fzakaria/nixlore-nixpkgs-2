From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptonite: fix compilation with avx
Date: Wed, 07 Dec 2022 22:49:48 +0000
Message-ID: <204239.c1341698578@nixpkgs.nixlore.dev>
In-Reply-To: <204239@nixpkgs.nixlore.dev>
References: <204239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204239#issuecomment-1341698578
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel comfortable merging a change to a widely-used crypto library in Haskell without at least the upstream maintainer commenting on it (especially for a use-case that most users won't be affected by).

Although cryptonite is somewhat known for having slow reviews of PRs, so I can understand your frustration...
