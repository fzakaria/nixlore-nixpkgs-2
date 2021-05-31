From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ettercap - Upper right corner buttons icon incorrectly displayed.
Date: Mon, 31 May 2021 12:20:44 +0000
Message-ID: <125077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125077
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
ettercap - Upper right corner buttons icon incorrectly displayed.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `pkgs.ettercap` by adding home.packages = [ pkgs.ettercap ]
2. Exec `home-manager switch` to install ettercap
3. Exec `ettercap -G` to run ettercap with gtk gui

**Screenshots**
Upper right corner buttons seems not loaded, but gtk element (like checkbox) works fine.
![image](https://user-images.githubusercontent.com/25173827/120191659-ca2a3980-c24c-11eb-8fc7-4d3bac57baff.png)

**Additional context**
I setup `XDG_DATA_DIRS ` by following [NixOS/nixpkgs/issues/47094](https://github.com/NixOS/nixpkgs/issues/47094), but no changes.

**Notify maintainers**
@pSub 

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.11`
 - channels(vanilla): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/vanilla/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125077
