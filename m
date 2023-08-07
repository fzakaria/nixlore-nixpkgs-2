From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcHEAD.inline-c-cpp: drop obsolete override
Date: Mon, 07 Aug 2023 23:25:37 +0000
Message-ID: <247824.c1668699069@nixpkgs.nixlore.dev>
In-Reply-To: <247824@nixpkgs.nixlore.dev>
References: <247824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247824#issuecomment-1668699069
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes do nothing to unbreak inline-c-cpp (GHC < 9.4 works, GHC >= 9.4 is broken), but I think the simplification of the overrides will be a decent enough first step.
