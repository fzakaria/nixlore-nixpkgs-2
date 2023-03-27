From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: hide darwin jobs in hydra-report.hs
Date: Mon, 27 Mar 2023 03:21:40 +0000
Message-ID: <223042.c1484425244@nixpkgs.nixlore.dev>
In-Reply-To: <223042@nixpkgs.nixlore.dev>
References: <223042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223042#issuecomment-1484425244
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure whether I understand what you mean. If there are darwin channel blockers in the haskellPackages set, then they (and imo only they) should be included in the mergeable set.

What I tried to refer to was the "input" commit. It wouldn't make much sense to start out with a nixpkgs commit that's very broken on darwin, as happened with this PR, which is based off a version with a broken build of a `nix` dependency.
I don't think this is actionable on the haskell side of things though, so consider this off-topic. (and +1 on the merge)
