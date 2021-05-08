From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to use cargo-binutils ?
Date: Sat, 08 May 2021 09:06:26 +0000
Message-ID: <122166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122166
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stupremee  sorry to bother you with this. Is there a way to document how to use cargo-binutils ?
I added it to may `buildInputs` inside `mkShell`, but `cargo size` still says
```
Failed to execute tool: size
No such file or directory (os error 2)
```

**To Reproduce**
Steps to reproduce the behavior:
1. add `cargo-binutils` inside a buildInputs of a mkShell
2. call `cargo size`

**Expected behavior**
no error output

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
let me know if I'm doing something wrong here.
Maybe the ideal thing would be to add something in the description?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122166
