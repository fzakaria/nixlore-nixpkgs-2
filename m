From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dwarf Fortress does not display window contents on macOS
Date: Tue, 06 Dec 2022 20:40:08 +0000
Message-ID: <204851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204851
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running Dwarf Fortress (`nix run nixpkgs#pkgsx86_64Darwin.dwarf-fortress`) on darwin-aarch64 opens a window that is completely white. It receives inputs and sound also plays, but nothing is displayed. This might be due to the package not having an app bundle as an output (e.g. 'Applications/Dwarf Fortress' next to bin)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run dwarf-fortress on macOS

### Expected behavior
Window opens with graphics displayed

### Screenshots
![image](https://user-images.githubusercontent.com/3987560/206016408-c7131816-5a0b-498c-96e1-49d6282ad4f0.png)

### Notify maintainers

@a1russell @robbinch @roconnor @abbradar @numinit @shazow

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
saiko@mulex-copan ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(saiko): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204851
