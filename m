From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09]: python3Packages.nmigen: fix build
Date: Thu, 10 Sep 2020 19:37:40 +0000
Message-ID: <97624.c690673423@nixpkgs.nixlore.dev>
In-Reply-To: <97624@nixpkgs.nixlore.dev>
References: <97624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97624#issuecomment-690673423
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight problem: the commit you've referenced in the cherry-pick, 275718d4f17d9a5dea0d1af25032a55a2c62d3a0, isn't the final commit that made it into `master`. Whoever merged it into `master` must have done a rebase-merge. Could you fix this please? Otherwise the commit you're referring to will be garbage collected by everything and will cease to exist.
