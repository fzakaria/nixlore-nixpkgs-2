From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Mon, 03 Apr 2023 08:57:34 +0000
Message-ID: <224451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent shift to POSIT (#219275) from MRAN has caused issues with the hash as  POSIT is not a pure mirror of CRAN and the packages are modified (by changing the DESCRIPTION file). This changes the CRAN packages in the rPackages tree to the official CRAN respository and updates all the hashes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224451
base-commit: d8d5d73bac777eab35e05e1347818b91f314a9f0
