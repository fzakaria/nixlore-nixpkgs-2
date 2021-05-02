From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 02 May 2021 10:36:49 +0000
Message-ID: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DO NOT MERGE

Testing https://github.com/NixOS/nixpkgs/issues/120832 with:

```
find . -name "*.nix" -exec $(nix-build -A nixpkgs-fmt)/bin/nixpkgs-fmt {} \;
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121490
base-commit: f5f8f2415e5959933351cbcc8dce3afe20796cfc
