From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bottles: vulkan/dxvk doesnt work on runners
Date: Sat, 23 Jul 2022 05:54:18 +0000
Message-ID: <182539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182539
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vulkan/dxvk doesnt work on bottles. Vulkan is working correctly on my laptop as vkcube, vulkaninfo and the game im trying to run on bottles (that i ran thru wineWowPackages.staging + dxvk install from the official archive file) run perfectly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open bottles
2. Create a bottle for gaming
3. Install a game.
4. Watch the "directx error" pop up.

Also, the dxvk log files say that the "VK_KHR_surface" extension failed to load.

### Expected behavior
DXVK/Vulkan should work on bottles.

### Screenshots
![image](https://user-images.githubusercontent.com/78878262/180592453-a12d5059-871a-46b9-8e4f-70209b9bda07.png)


### Additional context


### Notify maintainers
@psydvl @SCOTT-HAMILTON
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/qx63l5swii7wll35xfgj7jqhycf9iy19-bash-interactive-5.1-p16-dev
copying path '/nix/store/qx63l5swii7wll35xfgj7jqhycf9iy19-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12-zen1, NixOS, 22.11 (Raccoon), 22.11pre393241.a65b5b3f550`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182539
