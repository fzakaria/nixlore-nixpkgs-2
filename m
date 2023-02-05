From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android Studio can't run emulators
Date: Sun, 05 Feb 2023 20:53:48 +0000
Message-ID: <214817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214817
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Android Studio can't run emulators, display: `Not enough memory to run HAXM`

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `android-studio` in `environment.systemPackages`
2. run `android-studio`
3. create an emulator
4. run the emulator
5. display `Not enough memory to run HAXM`

### Expected behavior
Emulator can run

### Screenshots
![image](https://user-images.githubusercontent.com/1270490/216845103-5f091cc7-0c6c-432e-b4da-6b2ad9459544.png)

### Additional context

### Notify maintainers

@alapshin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 ~/C/nixos-config   *~  nix-shell -p nix-info --run "nix-info -m"                                                                                                                       
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230204.0591d6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/store/n14283gcxp1l2qj0h53lngw4rl4y9xkd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214817
