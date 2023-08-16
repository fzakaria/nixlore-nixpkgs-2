From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: replace --no-clobber with --update=none
Date: Wed, 16 Aug 2023 14:43:28 +0000
Message-ID: <248735.c1680750801@nixpkgs.nixlore.dev>
In-Reply-To: <248735@nixpkgs.nixlore.dev>
References: <248735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1680750801
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that there's already an [integration test building the merged docker images](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/docker-tools.nix#L404-L417). I'm not able to build to the tests (`nixosTests.docker-tools`) on `master` so I can't tell if the merged-image tests were failing before or not.
