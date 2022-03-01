From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `perlPackages.XMLLibXSLT` fails on M1 Mac
Date: Tue, 01 Mar 2022 16:32:42 +0000
Message-ID: <162390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162390
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Running the command  ```nix-env -iA nixpkgs.texlive.combined.scheme-full``` fails with errors on M1 Mac. 

See log.

**Steps To Reproduce**

1. Run nix-env -iA nixpkgs.texlive.combined.scheme-full
2. Failure.

**Expected Behavior**
A successful installation of the package.

**nix-env --version output**
```nix-env (Nix) 2.6.1```

**Additional context**
[texlive-nix-log.txt](https://github.com/NixOS/nix/files/8155234/texlive-nix-log.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162390
