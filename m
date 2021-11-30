From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: assert that host->target == build->target tools
Date: Tue, 30 Nov 2021 22:13:34 +0000
Message-ID: <147966.c983067520@nixpkgs.nixlore.dev>
In-Reply-To: <147966@nixpkgs.nixlore.dev>
References: <147966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147966#issuecomment-983067520
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 okay, changed this to add a few asserts which make the current assumptions clearer (NB: these assumptions didn't get introduced in #147260, but were already there before since e. g. the build->target `CC`, `LD` etc. would leak into settings and thus into the resulting GHC's run time).

Can you take another look?
