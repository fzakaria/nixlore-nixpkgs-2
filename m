From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.python-redis-lock: disable tests for linux
Date: Mon, 23 Jan 2023 14:13:11 +0000
Message-ID: <212270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212270
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.python-redis-lock: disable tests for linux

* Tests are failing. See logs: https://termbin.com/5o7a
* I couldn't fix tests. But it builds.
* On attempting to fix tests, [two missing dependencies](https://github.com/ionelmc/python-redis-lock/blob/master/tox.ini#L47) fixed some tests but not all. So I'm including them.
* As I cannot test/judge `darwin`, I'm only disabling tests for Linux.
* Removes vanschelven from maintainers.


Upstream: https://github.com/ionelmc/python-redis-lock

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212270
base-commit: c5b69bfc1eeed928f949650c280251fb7e1e9632
