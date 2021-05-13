From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 11:38:24 +0000
Message-ID: <122806.c840500844@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#issuecomment-840500844
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want this as an intermediate solution at the very least because it allows us to clean up the `haskell-updates` jobset in a simple and maintainable way.

In the future, I'd like to rework how platforms work in `hackage2nix` by allowing us to prescribe `meta.platforms` and `meta.badPlatforms` (which would be the successor to `unsupported-platforms`). The only conceptual trouble left to solve is how to distinguish between platforms as strings (like we have in `unsupported-platforms`) and named platform lists from `lib.platforms`.
