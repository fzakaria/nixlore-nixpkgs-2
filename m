From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lightgbm: init at 2023-02-18
Date: Sat, 18 Feb 2023 14:55:13 +0000
Message-ID: <216971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216971
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding lightgbm with cli tool, r-package, and other features. WIP. Basic CLI package builds. Mostly based on the xgboost package build. To do:

- R package started but needs patching
- CUDA version builds to 100% but fails on ld errors
- HDFS Version
- Java wrapper
- Test on other systems
- Should this shared library be used as an input to the python package?

@jbedo, @teh, @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216971
base-commit: a1970c010db531ccc21b742079d7dff5d4fb1842
