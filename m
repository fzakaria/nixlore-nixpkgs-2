From: "bastomiadi" <bastomiadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install mysql-workbench because dependency used older python
Date: Tue, 08 Mar 2022 05:00:50 +0000
Message-ID: <163258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163258
X-GitHub-Login: bastomiadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error when building mysql-workbench

### Steps To Reproduce
Steps to reproduce the behavior:
1. add mysql-workbench in : sudo nano /etc/nixos/configuration.nix 
2. then sudo nixos-rebuild switch
3. pynacl-1.4.0 must be using 3.7 python version or newer (3.9) not 2.x, check here : https://python.on-nix.com/

### Expected behavior
Can Install mysql-workbench in nix-system,
Update this package for suitable using installed phyton in machine

### Screenshots
![Screenshot_20220306_043906](https://user-images.githubusercontent.com/13336571/157168936-b209a111-8e5b-486c-a7ab-b1aca41b3389.png)

### Metadata
bastomi@nugrohoeku:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336340.2ebb6c1e5ae"`
 - channels(bastomi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163258
