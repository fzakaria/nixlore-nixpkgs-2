From: "crazazy" <crazazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neochat segfaults
Date: Tue, 09 Feb 2021 17:52:43 +0000
Message-ID: <112542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112542
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
When launching neochat, it returns a segmentation fault

**To Reproduce**
Steps to reproduce the behavior:
1. run `nix run nixpkgs.neochat`
2. run `neochat`

**Expected behavior**
The neochat GUI should launch

**Notify maintainers**
@peterhoeg 
@mjlbach 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `0`
 - host os: `Linux 5.4.94, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(crazazy): `"nixUnstable-21.03pre268853.d9c6f13e13f"`
 - channels(root): `"NUR, nixos-21.03pre268835.8c8731330b5"`
 - nixpkgs: `/nix/store/izhxapswz2jp7z0w3fdrgfgwbgy2j5zn-nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# these all link to the same derivation but..
- neochat
- matrique
- spectral
# a list of nixos modules affected by the problem
module:
# n/a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112542
