From: "hansemschnokeloch" <hansemschnokeloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware workstation / player font issue (square characters instead of text)
Date: Sat, 11 Jun 2022 09:47:58 +0000
Message-ID: <177270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177270
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fonts are missing, square characters are displayed

![vmware](https://user-images.githubusercontent.com/792829/173182655-98c74116-a0c8-4d11-ae3b-c1654821a3d4.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vmware-workstation
2. Start vmware workstation or player

### Additional context
I started a discussion on https://discourse.nixos.org/t/font-issue-with-vmware-workstation/19669

### Notify maintainers

/cc @deinferno

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.714.e5556c75ac0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177270
