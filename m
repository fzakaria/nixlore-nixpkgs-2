From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symengine: 0.7.0 -> 0.8.1
Date: Wed, 22 Sep 2021 13:38:09 +0000
Message-ID: <137709.c924939532@nixpkgs.nixlore.dev>
In-Reply-To: <137709@nixpkgs.nixlore.dev>
References: <137709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137709#issuecomment-924939532
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both major changes look good to me.

> - Let 0 * real be exactly 0 (fix `#1559`) - `#1769`
> - Return SYMENGINE_NOT_IMPLEMENTED in basic_solve_poly - `#1668`

Build result looks good, cannot test deep.

---

Result of `nixpkgs-review pr 137709` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python38Packages.symengine
- python39Packages.symengine
- symengine
