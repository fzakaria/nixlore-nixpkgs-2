From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make openldap tests run in parallel
Date: Fri, 17 Mar 2023 23:23:35 +0000
Message-ID: <221734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `openldap` test suite is painfully slow and completely serial.  It also [appears to contain highly nondeterministic tests](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474492037).

We should run these tests in parallel (`enableParallelChecking=true` is not enough) to ferret out all of the load-dependent/flaky tests once and for all, instead of playing whack-a-mole.

I will do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221734
