From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nix-gc: Execute nix-collect-garbage directly
Date: Wed, 25 May 2022 03:31:24 +0000
Message-ID: <174389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174389
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to wrap this simple invocation in shell code.

Noticed by inspecting `systemctl cat nix-gc` once.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174389
base-commit: 137121f74ede085fc1912c836e2a58b5c78d4158
