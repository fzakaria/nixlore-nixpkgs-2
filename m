From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.dm-sonnet: mark broken
Date: Fri, 23 Sep 2022 18:06:52 +0000
Message-ID: <192655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192655
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.dm-sonnet: mark broken

  > ERROR: Could not find a version that satisfies the requirement etils[epath] (from versions: none)
  > ERROR: No matching distribution found for etils[epath]

   logs: https://termbin.com/ttvk


* Goal is to avoid **false positive** in upstream builds.
  - Please, feel free to propose a fix in a **new** PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192655
base-commit: 1e0ede1175e3ce4a08bb1036590abec7a3d5f966
