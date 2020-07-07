From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update.nix: Allow passing overlays
Date: Tue, 07 Jul 2020 19:47:44 +0000
Message-ID: <92628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Previously](https://github.com/NixOS/nixpkgs/commit/bacb0969f215faf1ef51ee68bad35b273bc0b418), we relied on `NIX_PATH` for passing overlays but with flakes, we should pass them explicitly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92628
base-commit: 976856c30c74f626893c0c974cd853f0ebe16cc4
