From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Fri, 24 Sep 2021 11:40:49 +0000
Message-ID: <139316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is ready to be reviewed

--

Fixing:
* python3Packages.zc_buildout: 2.13.4 -> 3.0.0b2

Adding:
* python3Packages.jaeger-client: init 4.6.1
* python3Packages.threadloop: init 1.0.2

I have simplified this PR. To avoid adding too many old python packages. Tests are disabled on purpose. (It is not out of laziness.)

This is a dependency of `sygnal` (#137092) and popped up as inner dependency at OpenStack too (where?), I had scrapped it at PR #136533 . As @Kloenk is in need of it, I'm offering it again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139316
base-commit: 2b6b25e6063ba921e4ff24385eebc03c76d222ff
