From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/check-meta: remove onlyLicenses check
Date: Thu, 17 Feb 2022 12:36:13 +0000
Message-ID: <160467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160467
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/154031. I could not find a reason for this check to exist and @wmertens has not replied. `meta.license` needs not be an attribute of `lib.licenses`, so allow/blocklists should not either.

cc @ony @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160467
base-commit: ad29b2d5536396fefe6ca649afe52378d5ef0066
