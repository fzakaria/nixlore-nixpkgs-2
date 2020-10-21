From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update macOS SDK
Date: Wed, 21 Oct 2020 01:51:20 +0000
Message-ID: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a growing number of failures on hydra for packages requiring the 10.13 SDK on macOS. What is the timescale on a possible update, and what would that involve? Alternatively, would there be some way to build certain packages against the 10.13 SDK while keeping the default stdenv and majority of packages 10.12-compatible?

Related:
https://github.com/NixOS/nixpkgs/pull/99133 (folly)
https://github.com/NixOS/nixpkgs/pull/101125 (apk-tools)
https://github.com/NixOS/nixpkgs/issues/97479 (various)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101229
