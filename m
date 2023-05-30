From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.heirloom: init at 070715
Date: Tue, 30 May 2023 12:52:41 +0000
Message-ID: <234894.r1450848349@nixpkgs.nixlore.dev>
In-Reply-To: <234894@nixpkgs.nixlore.dev>
References: <234894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234894#pullrequestreview-1450848349
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it needed? - There's a bug with GNU sed where it doesn't interact with standard input pipes properly when compiled with meslibc, causing some configure scripts (for example binutils) to fail. It's possible to fix GNU sed but I wasn't able to.

Interesting, how will we prioritize heirloom `sed` over coreutils's `sed`?

---

Added some potential `URL` links to add, IDK if licenses automatically get the spdx urls if there isn't one set?
