From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] rPackages: package updates
Date: Mon, 01 Nov 2021 19:21:01 +0000
Message-ID: <144149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144149
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last package set bump before transitioning to R 4.1.2.

﻿- rPackages: update CRAN and BIOC package sets
- fix httpgd cairo dependency missing
- rPackages: fix packages requiring home during build
- rPackages: fix compression library dependencies
- rPackages.BayesXsrc: fix build
- rPackages.RoBMA: fix missing dependency
- rPackages: fix builds requiring home
- rPackages: fix builds requiring gsl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144149
base-commit: b165ce0c4efbb74246714b5c66b6bcdce8cde175
