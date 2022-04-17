From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exaile fails to start: "python3: not found"
Date: Sun, 17 Apr 2022 09:24:36 +0000
Message-ID: <169031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169031
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The program `exaile` does not launch, because it cannot find python.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the user channel `nixpkgs` to `https://nixos.org/channels/nixpkgs-unstable`
2. Run `nix-shell -p exaile --run exaile`

This will output,
```console
/nix/store/aaaa....-exaile-4.1.1/bin/..exaile-wrapped-wrapped: line 14: exec: python3: not found
````

### Expected behavior
For the GUI application Exaile to launch.

### Notify maintainers

@ryneeverett

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine), 21.11.20220415.278ecd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(aidan): `"home-manager, nixpkgs-22.05pre369575.0b43a436fbb"`
 - channels(root): `"nixos-21.11.336755.efea022d6fe, home-manager-21.11.tar.gz"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169031
