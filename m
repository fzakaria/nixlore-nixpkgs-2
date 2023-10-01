From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Mobile: the screen locker is broken
Date: Sun, 01 Oct 2023 09:22:28 +0000
Message-ID: <258364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258364
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The screen locker doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Lock the device
2. wait some time(this doesn't always happen only after some minutes)

### Screenshots
![photo_2023-10-01_11-18-06 cleaned](https://github.com/NixOS/nixpkgs/assets/24614168/e8386707-48dd-472b-a137-1d49f50cfe1c)

### Notify maintainers

 @ttuegel @nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230929.f5892dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258364
