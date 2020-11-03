From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network-ssh: fix test
Date: Tue, 03 Nov 2020 09:37:42 +0000
Message-ID: <102530.c721006592@nixpkgs.nixlore.dev>
In-Reply-To: <102530@nixpkgs.nixlore.dev>
References: <102530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102530#issuecomment-721006592
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I have with #91744 is that I don't want to touch the `initrd-ssh`-module right now as the current behavior is (from my PoV at least) rather unintuitive and I'm too afraid to change something there and probably causing further breakage.

I filed this PR since I wrote a similar testcase for a personal pet-project where I encountered the same issue, so I figured that it would make sense to fix this test as well. Until we have a working solution everyone agrees on, it would make sense IMHO to use this (temporary) fix to make sure that the current functionality works fine and we don't introduce some accidental regressions.
