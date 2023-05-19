From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: update stackage and hackage
Date: Fri, 19 May 2023 15:37:00 +0000
Message-ID: <231162.c1554765246@nixpkgs.nixlore.dev>
In-Reply-To: <231162@nixpkgs.nixlore.dev>
References: <231162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231162#issuecomment-1554765246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Hydra gets a long a bit more, I'd merge this PR before branch-off (likely later today), as there are no breaking changes present.

This will cause a full rebuild of `haskellPackages` on `staging-next` (which shouldn't break anything though), is that okay with you @vcunat? I'm guessing staging-next is not a very pressing issue at the moment, as it doesn't target branch-off?
