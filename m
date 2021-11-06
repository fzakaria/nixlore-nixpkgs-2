From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-vpn: .desktop file doesn't work with rofi (no such file or directory)
Date: Sat, 06 Nov 2021 13:09:50 +0000
Message-ID: <144878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144878
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Runnning mullvad-vpn through 'rofi -show drun' gives an error

### Steps To Reproduce
Steps to reproduce the behavior:
1. run 'rofi -show drun'
2. select 'Mullvad VPN'
3. press enter

### Expected behavior
The program opens

### Additional context
Same happens when running mullvad-vpn.desktop using dex
Removing the double quotes from the Exec= line fixes the problem for me.

### Notify maintainers

@flexagoon @ymarkus @Br1ght0ne

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.14-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre327669.b67e752c29f"`
 - channels(nico): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144878
