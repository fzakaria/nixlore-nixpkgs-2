From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode.fhs: won't start first time
Date: Tue, 01 Aug 2023 07:22:27 +0000
Message-ID: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use sway. I installed vscode.fhs, from the unstable or stable channel, it doesn't change the problem. NIXOS_OZONE_WL=1 did, but when it starts up, it either starts up or not. The package was installed from unstable because it solves the problem with libgles(https://github.com/NixOS/nixpkgs/issues/243372), I thought this was the problem that it either opens or not, but it turned out not to be so. I don't know what to do with it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vscode
2. Open vscode in sway

### Expected behavior
To open it the first time.

### Screenshots
Here the window opens when it is temporarily opened and closed.
![image](https://github.com/NixOS/nixpkgs/assets/86075850/f83ec011-b091-4926-9157-a5a20615081f)

And here a window opens with a lower curtain, and as I noticed, when it opens like that, it starts up instead of closing.
![image](https://github.com/NixOS/nixpkgs/assets/86075850/aebd0939-58f0-4f6a-93f2-2e750c9d35bc)

bottom curtain
![image](https://github.com/NixOS/nixpkgs/assets/86075850/c1bd0ee2-25e9-40ac-b126-d888efafe009)

It can and will start sometimes from the first time, and maybe from 10.
### Additional context
https://pastebin.com/tdPwGiqU
Here is the log of an unsuccessful opening, when it closes after a second.

And here is the log when it successfully opens and everything works.
https://pastebin.com/Ssyq2C9v

### Notify maintainers
@eadwu 
@Synthetica9 
@maxeaubrey 
@bobby285271 

### Metadata
```console
~ -> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.2300.f3fbbc36b4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246509
