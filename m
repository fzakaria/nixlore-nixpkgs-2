From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Tue, 03 May 2022 17:12:00 +0000
Message-ID: <171418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new cross system targeting mingwW64 + ucrt using an llvm-based toolchain.

Similar in spirit to and inspired by @mstorsjo's https://github.com/mstorsjo/llvm-mingw.

Among other benefits of LLVM + ucrt, this will be necessary to build a GHC compiler targeting Windows in 9.4 or later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171418
base-commit: d954878d809103dce1deef350ea476c5175af16d
