From: "K0-RR" <K0-RR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dash to panel gnome shell extension has broken version number
Date: Thu, 27 Jan 2022 13:57:27 +0000
Message-ID: <157005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157005
X-GitHub-Login: K0-RR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
![Screenshot from 2022-01-27 14-34-18](https://user-images.githubusercontent.com/43277609/151371997-25c14050-aefd-4a13-b67f-0a91e76f8948.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -i gnome-shell-extension-dash-to-panel
2. Open a gnome extension manager and look at the built-in version of the dash to panel extension

### Expected behavior
The version should be 45, not 9999.

### Notify maintainers

https://github.com/mounium

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(nacia): `""`
 - channels(root): `"nixos-21.11.335481.604c44137d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157005
