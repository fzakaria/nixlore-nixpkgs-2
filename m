From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk: expliictly mark as 'enableParallelBuilding = false;'
Date: Sun, 24 Oct 2021 13:05:58 +0000
Message-ID: <142745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142745
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this change does not make build sequential. Build system still
uses it's way to parallelize the build.

The only effect of this change is not to pass unsupported -j option
to Makefile when nixpkgs default will be switched to

    enableParallelBuilding = true;

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142745
base-commit: cc5c8513567060ff69483c4d4d422f08a27770cc
