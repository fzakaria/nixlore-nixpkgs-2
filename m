From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [osu-lazer] The game cannot detect the tablet.
Date: Fri, 19 Nov 2021 14:19:05 +0000
Message-ID: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the latest version of `pkgs.osu-lazer`: https://github.com/ppy/osu/releases/tag/2021.1113.0.
The game cannot detect my tablet, but OpenTabletDriver config utils can.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Tablet driver by adding `hardware.opentabletdriver.enable = true;`
2. Plug tablet (I have one CTL-471), 
3. ...

### Screenshots
![image](https://user-images.githubusercontent.com/25173827/142637230-4475cd2b-86af-4510-a67b-5753e3f3e250.png)

### Additional context
I'm not tested osu-lazer in another distro, I'm not sure if this is an upstream issues.
I check the log of osu! in `.local/share/osu/log/`, but I got nothing related...

### Notify maintainers
@oxalica 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.16-xanmod1-cacule, NixOS, 21.05.20211115.46251a7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"agenix, nixos-21.05.4116.46251a79f75, nixos-hardware, nixos-unstable-21.11pre331460.931ab058daa"`
 - channels(vanilla): `"home-manager, nixpkgs-21.11pre331460.931ab058daa"`
 - nixpkgs: `/home/vanilla/.nix-defexpr/channels/nixpkgs
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146636
