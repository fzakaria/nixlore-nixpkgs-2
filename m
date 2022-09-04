From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxslt fails to cross compile
Date: Sun, 04 Sep 2022 19:16:31 +0000
Message-ID: <189764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189764
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior (on "staging" at time of writing):
1. `nix build .#pkgsCross.aarch64-multiplatform.libxslt`

### Build log
```
...
configure: error: no suitable Python interpreter found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189764
