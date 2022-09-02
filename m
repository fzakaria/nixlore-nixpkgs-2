From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: Jailbreak for GHC 9.*
Date: Fri, 02 Sep 2022 19:58:51 +0000
Message-ID: <189234.c1235852294@nixpkgs.nixlore.dev>
In-Reply-To: <189234@nixpkgs.nixlore.dev>
References: <189234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189234#issuecomment-1235852294
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On 9.4.2 it doesn't build anymore/yet because of dependency build failures (`base-compat`). On 9.0 and 9.2 it still builds.

Don't expect much on the 9.4 set, no time was spent on that so far. E.g. the base compat problem is probably already half-fixed by bumping its version. Right now 9.4 just uses the LTS-19 constraints.
