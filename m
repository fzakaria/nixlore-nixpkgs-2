From: "vercingetorx" <vercingetorx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Font rendered improperly after switching to unstable
Date: Tue, 29 Aug 2023 02:53:34 +0000
Message-ID: <252069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252069
X-GitHub-Login: vercingetorx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After changing my channel to unstable and updating (and making no other changes), the text in many apps not longer renders properly. While looking for a solution almost every bug report I came across either blamed the issue on a new high dpi setting (which has since been reverted and removed) and issues with Chromium. I have tried implementing all suggested fixes I found with no change. Furthermore most of my apps are installed as Flatpaks and using Flatpak was supposedly one of the solutions. The font also affects Gimp (a Flatpak) which I'm confident is not Chromium (or Electron?) based, so the issue seems unrelated to those threads.

### Steps To Reproduce
Steps to reproduce the behavior:
update to unstable.

### Expected behavior
I expect the text to render properly and be readable.

### Screenshots
![temp](https://github.com/NixOS/nixpkgs/assets/40043405/982a98bf-c3b1-43cc-afd6-b04cb9ef5269)


### Additional context
Add any other context about the problem here.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.11 (Tapir), 23.11pre519597.a999c1cc0c9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(xioren): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252069
