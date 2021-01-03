From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird GTK titlebar buttons in KDE
Date: Sun, 03 Jan 2021 14:25:09 +0000
Message-ID: <108323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108323
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

GTK applications show weird buttons in the title bar when running on KDE.

![Screenshot_20210103_151829](https://user-images.githubusercontent.com/761151/103480832-fdb88300-4dd6-11eb-9cf8-70f73331f458.png)

**To Reproduce**
Steps to reproduce the behavior:
1. Install KDE, kde-gtk-config and gnome-themes-extra
2. Run KDE
3. Configure "Adwaita" as GTK theme using KDE's systemsettings
4. Reboot
5. Launch a GTK application with client side decorations (e.g., firefox or gedit)

Changing to another theme an then back to adwaita workarounds the issue for the current session, but after a reboot buttons become weird again.

**Expected behavior**

![Screenshot_20210103_151939](https://user-images.githubusercontent.com/761151/103480849-20e33280-4dd7-11eb-9c97-1d71c30b65b3.png)

**Notify maintainers**

@ttuegel @jtojnar @romildo

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(eduardosm): `""`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108323
