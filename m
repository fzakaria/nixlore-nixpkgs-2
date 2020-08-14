From: "indocomsoft" <indocomsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gjs failed to build
Date: Fri, 14 Aug 2020 15:31:12 +0000
Message-ID: <95433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95433
X-GitHub-Login: indocomsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, I'm getting exactly as this failed hydra job: https://hydra.nixos.org/build/125198506

**Describe the bug**
gjs failed to build with seemingly spurious test failure

**To Reproduce**
installing (+ building) gjs nix package should succeed

**Expected behavior**
The job should pass

**Screenshots**
nil

**Additional context**
https://hydra.nixos.org/build/125198506

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.14, NixOS, 20.09.git.d4bbe9a3ed8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - nixpkgs: `/home/julius/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95433
