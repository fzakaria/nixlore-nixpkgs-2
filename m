From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xalanc: explicitly disable parallel building
Date: Sun, 24 Oct 2021 20:20:31 +0000
Message-ID: <142780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142780
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel build fails due to incomplete dependencies between libraries
and headers within package. Let's disable parallel builds and try it on
in next release (it switched to cmake from autotools).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142780
base-commit: 260ccf163be904e208d78d9cabc1ef25239bd87a
