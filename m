From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/66] Staging next 2022-01-29
Date: Sat, 29 Jan 2022 00:56:40 +0000
Message-ID: <157215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This iteration is a bit special.  As there's a screen-locking mass rebuild regression (#157112), I picked fix for that and security fixes from `staging` except cases that would have lots of darwin rebuilds (which is more loaded now; `expat` + `rust`).  The intention is that this way we might be able to merge significantly quicker than usually while still getting the most urgent changes.  (EDIT: that includes avoiding more risky changes.)
- - -
workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
constitutents: https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
jobset: https://hydra.nixos.org/jobset/nixpkgs/staging-next

Previous staging-next: #154708

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157215
base-commit: cb78e66947b44f28299d39e38ea447e2a5f3c408
