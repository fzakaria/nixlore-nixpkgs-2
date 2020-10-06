From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] python3Packages.toggl-cli: 2.1.0 -> 2.2.1
Date: Tue, 06 Oct 2020 05:24:21 +0000
Message-ID: <99691.c704034970@nixpkgs.nixlore.dev>
In-Reply-To: <99691@nixpkgs.nixlore.dev>
References: <99691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99691#issuecomment-704034970
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on NixOS with `nix-build -A python3Packages.toggl-cli https://github.com/austinbutler/nixpkgs/archive/toggl-cli-backport.tar.gz`, though I didn't test beyond `result/bin/toggl --help`. I assume the individual commits are all cherry-picks from `master` and therefore fine.

I don't have merge powers so that's all I can offer.
