From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R2modman cant launch steam games
Date: Wed, 28 Jun 2023 15:51:20 +0000
Message-ID: <240369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you try to start any game from r2modman both modded and vanilla you get a terminal like window saying that

"You are missing the following 32-bit libraries, and steam may not run:
libc.so.6
Press enter to continue: "

After pressing enter the terminal like window closes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install r2modman
2. Launch any game using r2modman

### Expected behavior
The game should launch

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/76900289/5af4b588-a7de-47c3-99d5-cb555dc057e7)

### Additional context
Steam is installed using nixos options

### Notify maintainers
@huantianad
@aidalgol

(I might be stupid or something but i cant find where meta.maintainers list is)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[uricot@nixos-uricot:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.11 (Tapir), 23.11pre499022.e18dc963075`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(uricot): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240369
