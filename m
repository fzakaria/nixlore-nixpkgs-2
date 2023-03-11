From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: bring back 1.x for .databases
Date: Sat, 11 Mar 2023 16:20:22 +0000
Message-ID: <220680.r1335903483@nixpkgs.nixlore.dev>
In-Reply-To: <220680@nixpkgs.nixlore.dev>
References: <220680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220680#pullrequestreview-1335903483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Only acceptable if we spin out ansible into its own package set. Lots of packages that aren't ansible use fastapi and might depend on sqlalchemy through some other path as well.
