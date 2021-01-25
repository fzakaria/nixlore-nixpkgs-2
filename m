From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "webkitgtk: enable WPE_RENDERER"
Date: Mon, 25 Jan 2021 04:57:22 +0000
Message-ID: <110738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110738
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 132f7e6cfed4eaefe2aac9c867e5549b8e37591c.

This commit broke evolution & epiphany webkitgtk in some cases. See https://github.com/NixOS/nixpkgs/issues/110468. Unclear exactly what broke, but best to revert to be safe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110738
base-commit: aa8868c7cca8d30706a68a876d048968c83e1cf1
