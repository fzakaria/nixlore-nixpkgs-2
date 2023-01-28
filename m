From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Sat, 28 Jan 2023 09:54:25 +0000
Message-ID: <212912.c1407362140@nixpkgs.nixlore.dev>
In-Reply-To: <212912@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#issuecomment-1407362140
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could be wrong, but this looks like it could be an issue with `nixpkgs-review`, rebasing off the tip of `master` (what I just pushed), works fine and does not reproduce the failure. also `nix-build -A nixosTests.nextcloud` completes successfully.

Okay manually building the tests work fine, thank you :)

I'm interested to package Nextcloud 26 beta in order to better test and integrate upcoming versions for NixOS (I'm also doing some development for Nextcloud). Thank you for this work!
