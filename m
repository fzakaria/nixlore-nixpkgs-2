From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pgmanage.service` defines a package option, but does not use it in the service definition.
Date: Tue, 28 Dec 2021 00:59:20 +0000
Message-ID: <152406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152406
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pgmanage.service` defines a package option, but does not use it in the service definition.

https://github.com/NixOS/nixpkgs/blob/be5272250926e352427b3c62c6066a95c6592375/nixos/modules/services/databases/pgmanage.nix#L190

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set an alternative package to use
2. Rebuild system
3. Setting is ignored

### Expected behavior
As there is an option to set an alternative package, this setting should be honored. 

### Additional context
The current version of pkgs.pgmanage is broken, which was the motivation to actually use the package option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152406
