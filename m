From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome3 display abnormal
Date: Sat, 22 Aug 2020 07:21:53 +0000
Message-ID: <95967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95967
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On a ThinkPad X1 yoga Gen5 laptop. The desktop envirnment is Gnome3 on Xorg +GDM. Sometimes (usually when the on-screen keyboard is involved), a rectangular are on the screen will not be refreshed (see the screenshot).

**To Reproduce**
Steps to reproduce the behavior:
1. Login
2. Turn on-screen keyboard
3. open a terminal and touch the input area, then the on-screen keyboard appears.
4. Very often, above bug will happen.

**Expected behavior**
A clear and concise description of what you expected to happen.
The display should be normal, and all the screen should refresh normally.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![Screenshot from 2020-08-22 15-13-59](https://user-images.githubusercontent.com/2651231/90951153-b6b29c80-e48a-11ea-8dff-a498be47357a.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.03.2819.f0924dbf552 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```
services.gnome3.gnome-keyring.enable = true;
  services.gnome3.evolution-data-server.enable = true;
  services.gnome3.core-os-services.enable = true;
  services.gnome3.core-shell.enable = true;
  services.gnome3.core-utilities.enable = true;
  services.gnome3.glib-networking.enable = true;
  services.gnome3.gnome-initial-setup.enable = true;
  services.gnome3.gnome-settings-daemon.enable = true;
  services.gnome3.gnome-user-share.enable = true;
  services.gnome3.gnome-keyring.enable = true;
  services.gnome3.evolution-data-server.enable = true;
  services.gnome3.core-os-services.enable = true;
  services.gnome3.core-shell.enable = true;
  services.gnome3.core-utilities.enable = true;
  services.gnome3.glib-networking.enable = true;
  services.gnome3.gnome-initial-setup.enable = true;
  services.gnome3.gnome-settings-daemon.enable = true;
  services.gnome3.gnome-user-share.enable = true;
  services.xserver.enable = true;
  services.xserver.desktopManager={
    xfce.enable = true;
    gnome3={
            enable = true;
	    flashback.enableMetacity = true;
    };
  };
  services.xserver.displayManager.gdm.enable = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95967
