From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus doesn't know how to open files, unless launched from terminal first
Date: Thu, 16 Jun 2022 16:30:40 +0000
Message-ID: <177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177900
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Nautilus in sway, this does not happen in Gnome, right clicking a file like a .pdf, then "Open with other application" will show "No applications found for "file.pdf""

This happens for pretty much all files, though when doing this on a .jpg it shows "Imv" and "Signal Desktop" as possible applications to open in.

Launching Nautilus from a terminal works just fine.

### Steps To Reproduce

1. Launch Nautilus with a launcher like Wofi
2. Try to open a file
3. See as Nautilus does not know which programs to use to open a file

### Expected behavior
Nautilus should know how to open a file.

### Screenshots
![image](https://user-images.githubusercontent.com/13490857/174119330-4cd3f381-9f23-41dc-9617-3d0fedda6583.png)

### Additional context
Sway is configured with gtk wrapper features enabled.

### Notify maintainers

@bobby285271 @hedning @dasj19 @maxeaubrey

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.05 (Quokka), 22.05.20220614.9ff91ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177900
