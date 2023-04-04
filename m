From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 00:54:20 +0000
Message-ID: <224451.c1495190310@nixpkgs.nixlore.dev>
In-Reply-To: <224451@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#issuecomment-1495190310
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the snapshot system here works fine going forward, but I regularly need to produce retrospective snapshots, e.g. from 2018. Posit and MRAN were convenient for historical snapshots via nixpkgs because we could simply plug in a date. I think the R function to enable this feature in your PR would be quite trivial, say "take the latest package version as of a requested date." I'd rather not we not have to override a bunch to meet that need.
