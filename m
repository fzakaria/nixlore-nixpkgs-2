From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.pygame: marked broken for python >3.11
Date: Mon, 27 Feb 2023 21:38:25 +0000
Message-ID: <218680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218680
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.pygame: mark broken for python >3.11

> src_c/pypm.c:209:12: fatal error: longintrepr.h: No such file or directory

* It is already broken in master.
* `python310Packages.pygame` builds fine. Seems some issue specific to 3.11. (But don't ask me!)

Logs: https://termbin.com/l71yq

Only marking broken to reduce false positives in downstream builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218680
base-commit: 68196a61c26748d3e53a6803de3d2f8c69f27831
