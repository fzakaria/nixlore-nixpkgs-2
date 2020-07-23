From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avoid setuptools_scm
Date: Thu, 23 Jul 2020 04:19:03 +0000
Message-ID: <93688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93688
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since .git is considered not very reproducible, we should check (at least in my case) for usages of setuptools_scm and leaveDotGit in packages.

It might be reasonable to manually or otherwise pass versioning information, which I believe is usually what the package is used for.

This has the additional advantage of probably removing a git dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93688
