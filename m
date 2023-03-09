From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5/qtwebchannel.nix: omit $bin output if cross
Date: Thu, 09 Mar 2023 09:52:09 +0000
Message-ID: <220316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

QtWebChannel does not produce binaries when it is cross-compiled. Let's omit the `$bin` output in that case.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220316
base-commit: 2a278943b5f49559b4b1718ecede785d5d36d8b0
