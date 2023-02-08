From: "machadofguilherme" <machadofguilherme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error when updating the system
Date: Wed, 08 Feb 2023 22:51:03 +0000
Message-ID: <215396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215396
X-GitHub-Login: machadofguilherme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error when updating the system.

### Steps To Reproduce
After running the following commands:

`sudo nix-channel --update && sudo nixos-rebuild switch`

The system does not update.

### Expected behavior
The operating system should have been updated.

### Screenshots
![image](https://user-images.githubusercontent.com/33203070/217668632-990381f7-172f-46f6-b728-9ebbe07e0364.png)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-rc6, NixOS, 23.05 (Stoat), 23.05pre451903.5a350a8f31b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(machado): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215396
