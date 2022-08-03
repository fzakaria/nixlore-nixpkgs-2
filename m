From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ChessX 1.5.7 - Icons Problem
Date: Wed, 03 Aug 2022 12:41:50 +0000
Message-ID: <185012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185012
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Different ChessX themes lack different icons.

## Steps To Reproduce

### Install The Package

1. Install the latest `chessx` package from `nixpkgs`.
2. Run `chessx`.

### Choose Themes

1. `Edit > Preferences > Appearance`.
2. Select from the available options.

## Expected behavior

The icons should not be missing.

## Screenshots

### Breeze Theme

Icons missing in the main screen:

![image](https://user-images.githubusercontent.com/20538273/182607120-f1d83743-e94b-4bc8-865c-6ec0632e9dcf.png)

Icons missing in setup position screen:

- The bin icon is missing. It should be at the position of the yellow box.
- The four icons next to the reset button are missing.

![image](https://user-images.githubusercontent.com/20538273/182607184-78f02339-3bae-4ae0-8d17-0bf6e26f5a5e.png)

The problem exists **both** in the light and dark variants.

### Windows Theme

Icons missing in setup position screen:

- Three of the four icons next to the reset button are missing.

![image](https://user-images.githubusercontent.com/20538273/182608447-2d1393a7-c066-4b8e-ad39-a09638f89d82.png)

The problem exists **only** in the dark variant.

### Fusion Theme

No issues observed.

### Orange Theme

No issues observed.

## Notify maintainers
@luispedro 

## Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185012
