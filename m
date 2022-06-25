From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for cross-ghc (target aarch64-android) for 8.10.7
Date: Sat, 25 Jun 2022 15:12:45 +0000
Message-ID: <179006.c1166307877@nixpkgs.nixlore.dev>
In-Reply-To: <179006@nixpkgs.nixlore.dev>
References: <179006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179006#issuecomment-1166307877
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple things:

- Could you rebase this on the `haskell-updates` branch?  We generally ask that all haskell-related fixes go to that branch instead of `master`.
- Could you explain what this is fixing?  How can I confirm that this fix does the right thing, and there was actually a bug previously?
- The commit title, commit message, and PR title should be changed to match the format suggested in `CONTRIBUTING.md`.
- We have a bunch of compilers other than ghc-8.10.7. Does this fix need to be applied to them as well?
