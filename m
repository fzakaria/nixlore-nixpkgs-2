From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libraries missing from playonlinux's WINE
Date: Thu, 02 Mar 2023 08:35:55 +0000
Message-ID: <219126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219126
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to install Ultima Underworld 1, I get as far as a window saying "Please wait while the virtual drive is being created…" which never finishes, presumably because of these errors:

> Wine cannot find the ncurses library (libncurses.so.5).

and

> Wine cannot find the FreeType font library.  To enable Wine to use TrueType fonts please install a version of FreeType greater than or equal to 2.0.5.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.playonlinux`
2. Run `playonlinux`
3. Try to install Ultima Underworld 1 from GOG

### Expected behavior

The package should be installed.

### Screenshots

The progress window which never finishes: 
![Screenshot from 2023-03-02 21-33-44](https://user-images.githubusercontent.com/168301/222374587-498e5d6a-2721-4fb5-b2e1-e360f17b48f5.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@pasqui23

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 22.11 (Raccoon), 22.11.2912.d70f5cd5c3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219126
