From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_8, llvm_9, llvm_10: apply upstream fix for gcc-11
Date: Wed, 22 Sep 2021 21:50:15 +0000
Message-ID: <139022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139022
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On gcc-11 build fails due to missing <limits> include.
The fix pulls upstream change as is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139022
base-commit: f1f61e836663c012980bc43d9cd6750f4ae4bb04
