From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Tue, 08 Jun 2021 11:32:34 +0000
Message-ID: <125977.c856685673@nixpkgs.nixlore.dev>
In-Reply-To: <125977@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977#issuecomment-856685673
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly convinced that upgrading to 8.10.5 in this manner doesn't make sense. We could patch the issue causing the regressions, but we haven't set up aarch64-darwin bootstrap yet, so there is no actual benefit for us in upgrading.

I'll rebase the 8.10.5 changes out of this branch and open a separate PR for it. Also be warned that there will be a force push to this branch soon.
