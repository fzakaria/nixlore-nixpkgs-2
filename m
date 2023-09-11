From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Mon, 11 Sep 2023 19:20:23 +0000
Message-ID: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I am setting hardware.nvidia.powerManagement.enable = true my nvidia gpu wont boot after suspend or hibarnation.

### Steps To Reproduce
1. Set hardware.nvidia.powerManagement.enable = true
2. Apply config and reboot
3. Suspend Laptop
4. Try to start from suspend

### Expected behavior
Well my displaymanager to start after suspend and my laptop not to crash

### Additional context
I have a Asus TUF Gaming Laptop with an Ryzen 7 and Nvidia RTX 3060.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9incrwprw2s90minyy0gpmwbxmrkcx1v-source`
```
Neofetch
```console
[user@system:~]$  neofetch
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖            ld@LD-Laptop 
          ▜███▙       ▜███▙  ▟███▛            ------------ 
           ▜███▙       ▜███▙▟███▛             OS: NixOS 23.11.20230908.db9208a (Tapir) x86_64 
            ▜███▙       ▜██████▛              Host: ASUSTeK COMPUTER INC. FA506QM 
     ▟█████████████████▙ ▜████▛     ▟▙        Kernel: 6.1.51 
    ▟███████████████████▙ ▜███▙    ▟██▙       Uptime: 10 mins 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Packages: 2007 (nix-system), 940 (nix-user), 18 (flatpak) 
          ▟███▛             ▜██▛ ▟███▛        Shell: fish 3.6.1 
         ▟███▛               ▜▛ ▟███▛         Resolution: 1920x1080 
▟███████████▛                  ▟██████████▙   DE: Plasma 5.27.7 
▜██████████▛                  ▟███████████▛   WM: KWin 
      ▟███▛ ▟▙               ▟███▛            Icons: Nordic-darker [GTK2/3] 
     ▟███▛ ▟██▙             ▟███▛             Terminal: kitty 
    ▟███▛  ▜███▙           ▝▀▀▀▀              Terminal Font: monospace 10.0 
    ▜██▛    ▜███▙ ▜██████████████████▛        CPU: AMD Ryzen 7 5800H with Radeon Graphics (16) @ 4.463GHz 
     ▜▛     ▟████▙ ▜████████████████▛         GPU: NVIDIA GeForce RTX 3060 Mobile / Max-Q 
           ▟██████▙       ▜███▙               GPU: AMD ATI Radeon Vega Series / Radeon Vega Mobile Series 
          ▟███▛▜███▙       ▜███▙              Memory: 3618MiB / 31507MiB 
         ▟███▛  ▜███▙       ▜███▙
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘                                     
                                                                      
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254614
