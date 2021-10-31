From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnucash: fix icon loading
Date: Sun, 31 Oct 2021 23:28:02 +0000
Message-ID: <144056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144056
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnucash still requires an icon theme to be installed, but at least now
having eg. adwaita installed it'll show the icons

Fixes #55565

### nixpkgs-check report

**version:** `nixpkgs-check v0.1.0` on NixOS 21.05, sandbox = "true"
**packages declared changed:** {"gnucash"}
**manual tests declared performed:**
 * ✔ built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions
 * run a version rebased to 21.05 on a 21.05 machine

**complies with contributing.md:** ✔ yes
**package gnucash:** ✔ continued building
**closure size for gnucash:** ✔ stayed constant, at 795.9 MB
**tests of gnucash:** 😢 there are no tests
**binaries of gnucash:**
  * *updated binaries:*
    * ✔ gnc-fq-helper continued running successfully
    * ✔ gnc-fq-dump continued running successfully
    * ✔ gnucash-cli continued running successfully
    * ✔ gnucash continued running successfully
    * ✔ gnc-fq-check continued running successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144056
base-commit: 81251667f9ac14ffd421b82c0efecb7ece47da3e
