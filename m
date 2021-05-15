From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: add testpypi mirror
Date: Sat, 15 May 2021 18:26:38 +0000
Message-ID: <123146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123146
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make it easier to run nixpkgs-based tests from versions that
are still only on test-pypi, and should not cost anything significant.

### nixpkgs-check report

**version:** `nixpkgs-check v0.1.0` on NixOS 21.05, sandbox = "true"
**packages declared changed:** {"fetchurl"}
**manual tests declared performed:**
 * ✔ built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions
 * building rss2email v3.13.1 from test-pypi
 * running nixosTests.rss2email from that version

**complies with contributing.md:** ✔ yes
**package fetchurl:** 😢 still does not build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123146
base-commit: 0416cb2787d6250b689475982a83c7ccf2370003
