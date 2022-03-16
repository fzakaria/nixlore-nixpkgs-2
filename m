From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.knob: add patch for GHC 9 support
Date: Wed, 16 Mar 2022 01:11:17 +0000
Message-ID: <164339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164339
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch sent to upstream via email, but the package hasn't been updated in ten years.

Changes:
- IO.seek should now return the new offset so I used modifyMVar instead of modifyMVar_
- mkFileHandle now requires a RawIO instance for Device. Since this was not the case before and I don't think we need to actually support raw IO, I used DeriveAnyClass.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164339
base-commit: 1a78adaa30fee69e5172efe42579b4065b48067b
