From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-with-extensions can't find any extensions
Date: Thu, 04 Jun 2020 18:08:28 +0000
Message-ID: <89494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89494
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

the vscode-extensions directory has the structure
```
└── share
    └── vscode
        └── extensions
                 .. stuff
```
so `code` should be called with the argument `--extensions-dir /nix/store/<dir>/share/vscode/extensions/` instead of `--extensions-dir /nix/store/<dir>`

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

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
GitHub: https://github.com/NixOS/nixpkgs/issues/89494
