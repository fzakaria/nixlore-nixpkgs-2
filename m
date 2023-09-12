From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Revert "Merge pull request #253760 from chivay/bootstrap-scrt""
Date: Tue, 12 Sep 2023 23:20:44 +0000
Message-ID: <254836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254836
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#254073

If we revert the revert then hydra will build the bootstrap files for us and the hashes can be verified if one builds the packages locally too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254836
base-commit: f78122df472e2871b2623b82b8c38a3e9f2807ea
