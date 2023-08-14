From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Mon, 14 Aug 2023 22:03:50 +0000
Message-ID: <227900.r1577715313@nixpkgs.nixlore.dev>
In-Reply-To: <227900@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#pullrequestreview-1577715313
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. I think the commit title should refer to `libsForQt5.qtbase`
2. This still doesn't fix cross-compilation for me on its own, maybe the commit title should only clarify the part that it does fix (usage of a compiler for the buildPlatform)?
  - on the PR branch, it gets further in the build process but seems to require #220315 next
  - merged into staging via `nixpkgs-review`, some unrelated dependency-of-a-dependency fails

 …but I think it's a step in the right direction in general.
