From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nvidia: fix typo in PM assert
Date: Wed, 13 Oct 2021 15:41:10 +0000
Message-ID: <141528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141528
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple typo fix. The finegrained power management is the only feature dependant on offload. The persistence daemon just helps to avoid corruption after system sleep and works without offload.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141528
base-commit: f1220d72a3a06b0fbac1999b5c8a097d1d10cc0f
