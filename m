From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] m17n_lib: explicitly disable parallel building
Date: Sun, 24 Oct 2021 20:05:46 +0000
Message-ID: <142777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142777
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel build fails due to incomplete dependencies between libraries
within package. Let's fix it upstream first and meanwhile disable
parallel builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142777
base-commit: 260ccf163be904e208d78d9cabc1ef25239bd87a
