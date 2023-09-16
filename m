From: "slenderq" <slenderq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RetroArch / Libretro Bios loading does not seem to work.
Date: Sat, 16 Sep 2023 17:02:27 +0000
Message-ID: <255505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255505
X-GitHub-Login: slenderq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to emulate PS1 games. I have the correct bios (scph5501.bin) loaded to my .config/retroarch/system directory. 

When I use any PS1 core, (tried with Beetle PSX, PCSX ReARMed, SwanStation) they all fail to load the bios on running a rom.

Some games can still be played, but they may encounter issues with saving or any other features that rely on the bios.

Each playstation core in the core settings correctly reports the presence of the appropriate firmware.

I'm suspecting that there is some issue with the cores in the nix store.

Perhaps the bios change needs to edit something in the actual core files?

Anyone with more knowledge on how Retroarch works in Nixos have any ideas?


### Notify maintainers
@thiagokokada

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05.2162.6da4bc6cb07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255505
