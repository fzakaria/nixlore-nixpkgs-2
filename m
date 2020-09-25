From: "FrancisRussell" <FrancisRussell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Static overlay for `fmt` is broken
Date: Fri, 25 Sep 2020 19:01:24 +0000
Message-ID: <98778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98778
X-GitHub-Login: FrancisRussell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `fmt` library cannot be used via `pkgsStatic`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p pkgsStatic.fmt`

**Expected behavior**
`fmt` is compiled statically and I get Nix shell.

**Notify maintainers**
@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98778
