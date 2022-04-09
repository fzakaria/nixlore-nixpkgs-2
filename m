From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Sat, 09 Apr 2022 13:36:46 +0000
Message-ID: <166335.c1094028380@nixpkgs.nixlore.dev>
In-Reply-To: <166335@nixpkgs.nixlore.dev>
References: <166335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166335#issuecomment-1094028380
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you say "pull in this patch manually" for a dependency of `system-config-printer`, do you mean to 1) clone `nixpkgs`, 2) patch it there, and then 3) point `nix-channel` to this local copy as `<nixpkgs>`?

Yes, this is an option. What I do instead is to use [flake-utils-plus](https://github.com/gytis-ivaskevicius/flake-utils-plus) and use `patches` option to patch a flake `input` on-the-fly, way easier to test new PRs and pull in these quick fixes.
