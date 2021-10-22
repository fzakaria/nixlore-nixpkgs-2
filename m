From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pth: disable parallel building
Date: Fri, 22 Oct 2021 10:45:28 +0000
Message-ID: <142558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142558
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually written makefile relies on correct dependencies specificed
explicitly in the Makefile. Unfortunately they at least lack dependency
on common pre-generated 'pth_p.h' file.

Let's disable parallel build explicitly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142558
base-commit: 992ecc024f8eb68ee59eed8e347b738e43f5ebf0
