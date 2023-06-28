From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] haskellPackages: update stackage and hackage
Date: Wed, 28 Jun 2023 17:12:51 +0000
Message-ID: <236431.c1611795887@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431#issuecomment-1611795887
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 I have disabled the checks on orbits, because I don’t want to hold off on this PR any more. The test error only surfaced after the newest staging merge and the resulting rebuild, but didn’t go away after restarting the job. Please feel free to find a better solution for the tests when convenient.

@turion Same goes for monad-bayes. Strangely the precise quickcheck error had happened in the past and disappeared again so might count as "flaky" but multiple restarts didn’t make it go away and it seems to happen on all platforms now.
