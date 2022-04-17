From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Sun, 17 Apr 2022 13:07:08 +0000
Message-ID: <168316.c1100872010@nixpkgs.nixlore.dev>
In-Reply-To: <168316@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#issuecomment-1100872010
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like your idea. Platform tiers and hydra support aren't entirely relevant.

What matters to the flake is that the platform has enough of a stdenv that the packages *might* build. Given that the list of systems is not extensible from the outside, it's better to be a bit wider here.
