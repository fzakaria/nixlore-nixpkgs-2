From: "marvin-bitterlich" <marvin-bitterlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS hangs after shutdown/restart
Date: Tue, 15 Aug 2023 20:50:10 +0000
Message-ID: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388
X-GitHub-Login: marvin-bitterlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I restart or shutdown my computer, it doesn't actually shut down and hangs at the end till I forcefully kill power. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nixos plasma edition
2. Press shutdown/reboot
3. 50% chance to hit this 


### Expected behavior
The computer should cut power itself. 

### Screenshots
![20230815_214443](https://github.com/NixOS/nixpkgs/assets/644950/1224af43-3028-45f4-a93d-808ebc1b9c90)


### Additional context
I have an intel system with an nvidea gpu, nothing fancy going on (I think) config all auto generated, newest stable, allowed unfree with nvideoa driver

### Metadata

```console
[marvin@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.2775.720e61ed8de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(marvin): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```


If theres anything else I can provide I'll do so once I'm at my pc again :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249388
