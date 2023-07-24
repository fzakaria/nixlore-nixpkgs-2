From: "dnkmmr69420" <dnkmmr69420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug] Steam Proton games default back to the old xcursor
Date: Mon, 24 Jul 2023 19:44:31 +0000
Message-ID: <245234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245234
X-GitHub-Login: dnkmmr69420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `programs.steam.enable = true;` to `/etc/nixos/configuration.nix`
2. Rebuild NixOS
3. Set up steam and its games
4. Run a game using steam proton experimental
5. You see that the older xcursor is used instead of the desktop default, only happens in Steam Proton games.

### Expected behavior
The default DE cursor is used for Proton

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/104856296/5183fd09-1017-466c-a75c-6717fadb908c)

### Additional context
- I am using this on an NVIDIA system. Same thing happens for both XOrg and Wayland

- This also happens using the steam runtime as well

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245234
