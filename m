From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix accidental double wrapper (Darwin)
Date: Thu, 07 Jan 2021 15:03:14 +0000
Message-ID: <108681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108681
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already fixed on non-Darwin, but the fix missed that it was
also reintroduced for the Darwin code path at the same time.

Fixes: dd5d2482c9d ("emacs: Fix accidental double wrapping")

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108681
base-commit: e44a4abdbeb479a6cff041a80be9ec9e2cfa78ce
