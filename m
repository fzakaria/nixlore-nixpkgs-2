From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Korganizer can't add calendars
Date: Sat, 10 Sep 2022 12:33:34 +0000
Message-ID: <190671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing Korganizer, it's not possible to add a calendar. Only the "Knut" for debugging is available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `libsForQt5.korganizer`
2. Open `korganizer`
3. Got to settings > General > Calendar
4. Try to add calendar with "Add..."

### Expected behavior

Ability to add calendars just like on ubuntu.

### Screenshots

![image](https://user-images.githubusercontent.com/2829538/189483465-d8bc67a0-017b-4b7e-a78c-ef3dac5906b6.png)


### Additional context

`-`

### Notify maintainers

@alyssais @ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.05 (Quokka), 22.05.2889.67e45078141`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190671
