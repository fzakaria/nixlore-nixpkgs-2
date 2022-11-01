From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud Client 3.6.1 doesn't start
Date: Tue, 01 Nov 2022 13:18:47 +0000
Message-ID: <198944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198944
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Nextcloud client doesn't start anymore after the update to 3.6.1
When run from the console it shows:
`Segmentation fault (core dumped)`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p nextcloud-client --run nextcloud`

### Expected behavior
The Nextcloud client starts and shows it's main screen.

### Additional context
Attached the log from the home-manager service file.
[nextcloud.txt](https://github.com/NixOS/nixpkgs/files/9910095/nextcloud.txt)

My last working flake version is from the 18. October.

### Notify maintainers
@Kranzes @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.05 (Quokka), 22.05.20221018.47edaa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/c2ashkynf2ihx7mkjwbsjcbd03wl1nd7-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198944
