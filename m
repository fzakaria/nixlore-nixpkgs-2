From: "a15355447898a" <a15355447898a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Abnormal display of 'dig' output in Chinese
Date: Thu, 17 Aug 2023 15:45:14 +0000
Message-ID: <249760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249760
X-GitHub-Login: a15355447898a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`dig` outputs something like "\187\183\230\175\148\230" instead of Chinese when it should output Chinese.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Installation of `dig`
2. In the terminal use a command similar to the following `dig 我的世界.com`

### Expected behavior
Can output Chinese normally

### Screenshots
https://github.com/NixOS/nixpkgs/assets/62456287/5cda8107-67ad-4338-87f8-a9d7f3f7c687

### Additional context
The terminal is the one that comes with the gnome desktop.
https://github.com/NixOS/nixpkgs/assets/62456287/fa209acf-e436-40f3-99e2-041c499d483c

### Notify maintainers

@globin

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7, NixOS, 23.11 (Tapir), 23.11pre510561.18036c0be90f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249760
