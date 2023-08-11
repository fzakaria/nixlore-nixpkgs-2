From: "arunabh98" <arunabh98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Fix pymisp import errors
Date: Fri, 11 Aug 2023 18:31:35 +0000
Message-ID: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR attempts to resolve the following error
```
error: Module "pymisp"
does not explicitly export attribute "PyMISP"  [attr-defined]
    from pymisp import PyMISP
```

A normal install via pip does not yield any errors whereas the version installed via Nix does.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248568
base-commit: e6e55010858023a048cf36b4dd422a483878a581
