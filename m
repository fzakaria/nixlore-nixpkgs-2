From: "TotalChaos05" <TotalChaos05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lapce: remote session broken
Date: Thu, 06 Jul 2023 16:14:21 +0000
Message-ID: <241955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241955
X-GitHub-Login: TotalChaos05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot use remote shell or open files on remote device

### Steps To Reproduce
Steps to reproduce the behavior:
1. install lapce from nixpkgs unstable
2. connect to ssh host in lapce

### Expected behavior
ssh terminal opens at the bottom, folders can be opened using the open folders option

### Screenshots
Expected (lapce 0.2.7)
![2023-07-06_11-09](https://github.com/NixOS/nixpkgs/assets/70387628/0b124084-de9f-446c-8d88-62ebeb8ef3f1)

Actual (lapce 0.2.8)
![2023-07-06_11-09_1](https://github.com/NixOS/nixpkgs/assets/70387628/dc42098a-7d99-4154-871b-5c3b029845e2)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11.20230705.f292b49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@hostname:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11.20230705.f292b49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241955
