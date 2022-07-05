From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.powerdns: unbreak
Date: Tue, 05 Jul 2022 11:58:03 +0000
Message-ID: <180212.c1174975321@nixpkgs.nixlore.dev>
In-Reply-To: <180212@nixpkgs.nixlore.dev>
References: <180212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180212#issuecomment-1174975321
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dminuoso Thanks for this fix!

Could you rebase this on the `haskell-updates` branch?  We generally ask that all Haskell-related changes be rebased on `haskell-updates`.

> Package is not testable from nix because it relies on networking and an actual powerdns service being present.

It sounds like this might make a good candidate for a NixOS test?  As long as you're interested, of course.  Not having a NixOS test definintely wouldn't prevent merging this PR in!
