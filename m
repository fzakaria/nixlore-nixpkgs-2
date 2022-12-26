From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "treewide: use nativeBuildInputs with runCommand instead of inlining"
Date: Mon, 26 Dec 2022 18:06:16 +0000
Message-ID: <207852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207852
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#206775

Breaks installer tests, see https://hydra.nixos.org/build/203100465/nixlog/47

Don't see an obvious fix so let's just revert for now and figure it out later.

CC @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207852
base-commit: d72cf7be4825be52c905c816f8d49e1a25bfddc7
