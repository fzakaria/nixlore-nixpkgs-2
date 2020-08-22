From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescuetime: 2.16.2.1 -> 2.16.3.1
Date: Sat, 22 Aug 2020 06:28:44 +0000
Message-ID: <95883.c678602864@nixpkgs.nixlore.dev>
In-Reply-To: <95883@nixpkgs.nixlore.dev>
References: <95883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95883#issuecomment-678602864
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk any idea how I can ensure that this gets backported to `nixos-20.03`? Should I raise another PR for that by cherry-picking these commits?

Made a PR for the backport #95964. Usually one of the release maintainers will pick it up in a couple of days. General procedure for backports: (1) get the change merged in `master` first; (2) create a new branch from the `release-20.03` branch; (3) `git cherry-pick -x` the commit from master; (4) create a PR with `release-20.03` as the target, prepend the PR decscription by the release (e.g. `[20.03]`).
