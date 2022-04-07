From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 16:59:15 +0000
Message-ID: <167642.c1091984664@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091984664
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann that is indeed complete list. But I also don't expect these to move together with rest of the haskell ecosystem. Most likely they will move together with elm (compiler) releases so they might be a bit annoying to maintain for you during reoccurring work on haskellPackages.

I think it makes sense, we can still choose to ignore regressions, but it's useful to know they exist, so we can coordinate with you for a workaround. I imagine it's much more annoying for you to find out that elm-related things broke all of a sudden on `master`.
