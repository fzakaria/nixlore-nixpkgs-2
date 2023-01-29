From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: mangohud stopped working with soldier runtime beta
Date: Sun, 29 Jan 2023 13:21:07 +0000
Message-ID: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put "Steam Linux Runtime - Soldier" in client_beta
2. `MANGOHUD=1 %command%` in a Vulkan/DXVK/VK3D game
3. No mangohud

### Additional context
Add any other context about the problem here.

It works in all other places; even protontricks.

DXVK HUD still works and, oddly, other VK layers such as OBS_VKCAPTURE also still work.

@smcv Do you know of anything that has gone beta in the past week or two that might be incompatible with our still somewhat hacky setup?

### Notify maintainers

@jagajaga  @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.git.8ee16032bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213366
