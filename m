From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos-unstable] gnomeExtensions.no-activities-button doesn't work on the newest gnome
Date: Wed, 03 May 2023 19:50:10 +0000
Message-ID: <229735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gnomeExtensions.no-activities-button doesn't work on the newest gnome

### Steps To Reproduce
environment.systemPackages = with pkgs; [
    gnomeExtensions.no-activities-button
];

sudo nixos-rebuild --upgrade switch

### Expected behavior
Working extension

### Screenshots
![Screenshot from 2023-05-03 21-47-12](https://user-images.githubusercontent.com/23100970/236030409-c40a6dce-b810-4648-953b-75aef085507c.png)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[kamil@nixos:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05pre480050.1a411f23ba2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[kamil@nixos:~] gnome-shell --version
GNOME Shell 44.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229735
