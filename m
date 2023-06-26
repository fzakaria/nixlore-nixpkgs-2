From: "paladhammika" <paladhammika@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and Hyprland Incompatible on NixOS
Date: Mon, 26 Jun 2023 08:45:07 +0000
Message-ID: <239886.c1606990851@nixpkgs.nixlore.dev>
In-Reply-To: <239886@nixpkgs.nixlore.dev>
References: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886#issuecomment-1606990851
X-GitHub-Login: paladhammika
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to open nautilus in Hyprland. The process hangs at "Connecting to..." until finally opening.
![image](https://github.com/NixOS/nixpkgs/assets/93992898/8a2f2ffc-7aac-4092-822a-000e6664f04a)


---

Often time rebuilding home-manager produces the below issue:

```
❯ home-update
/nix/store/vvd50x0m9imrafrxp19qmpjvrwg980d1-home-manager-generation
Starting Home Manager activation
Activating checkFilesChanged
Activating checkLinkTargets
Activating writeBoundary
Activating installPackages
replacing old 'home-manager-path'
installing 'home-manager-path'
Activating dconfSettings
Activating linkGeneration
Cleaning up orphan links from /home/paladhammika
No change so reusing latest profile generation 16
Creating home file links in /home/paladhammika
Activating onFilesChange
Activating reloadSystemd
The user systemd session is degraded:
  UNIT                                LOAD   ACTIVE SUB    DESCRIPTION                             
● xdg-desktop-portal-hyprland.service loaded failed failed Portal service (Hyprland implementation)

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.
1 loaded units listed.
Attempting to reload services anyway...
```
