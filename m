From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Fri, 09 Dec 2022 03:23:38 +0000
Message-ID: <202022.c1343798674@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1343798674
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting my debugging results, since I don't have time to figure out a fix right this moment:

The error for `elmPackages.elm-format` seems to be that the jailbroken version of optparse-applicative (0.17.0.0) is adding an extra blank line now, which causes the golden tests checking command line usage output in the testsuite to fail.
