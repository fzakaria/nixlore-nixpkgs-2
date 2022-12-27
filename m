From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Adding option to build shared library for R
Date: Tue, 27 Dec 2022 19:19:01 +0000
Message-ID: <208004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208004
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trivialfis - Can we point the R package to this xgboost? Is it possible to build a single libxgboost.so shared object to satisfy R, Python, and the CLI? The R_LIB argument results in an xgboost.so object instead of libxgboost.so. I don't see an argument in the R package to point to an external shared object instead of building one itself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208004
base-commit: d5eaa1fa3367214318dc1e3b0033ee29a69191d2
