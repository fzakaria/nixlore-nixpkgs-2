From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] connman: add patch for CVE-2023-28488
Date: Sat, 20 May 2023 14:14:02 +0000
Message-ID: <231164.r1435411081@nixpkgs.nixlore.dev>
In-Reply-To: <231164@nixpkgs.nixlore.dev>
References: <231164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231164#pullrequestreview-1435411081
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, nixpkgs-review is happy, basic functional tests do not show issues and basically all other distributions applied the same patch.

Result of `nixpkgs-review pr 231164` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- CuboCore.coretoppings
- connman (connmanPackages.connman)
- connman-gtk (connmanPackages.connman-gtk)
- connman-ncurses (connmanPackages.connman-ncurses)
- connmanFull (connmanPackages.connmanFull)
- connmanMinimal (connmanPackages.connmanMinimal)
- connman_dmenu (connmanPackages.connman_dmenu)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
