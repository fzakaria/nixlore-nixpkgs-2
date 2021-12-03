From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Fri, 03 Dec 2021 12:31:25 +0000
Message-ID: <137621.c985481850@nixpkgs.nixlore.dev>
In-Reply-To: <137621@nixpkgs.nixlore.dev>
References: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621#issuecomment-985481850
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JoseExposito 

My conf dirs:

```
$ echo $XDG_CONFIG_DIRS
/etc/xdg:/home/balllazo/.local/share/flatpak/exports/etc/xdg:/var/lib/flatpak/exports/etc/xdg:/home/balllazo/.nix-profile/etc/xdg:/etc/profiles/per-user/balllazo/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg:/nix/store/5h67rdlif30b5q000gx2kdw3wkjv8v4c-gnome-settings-daemon-41.0/etc/xdg:/nix/store/5h67rdlif30b5q000gx2kdw3wkjv8v4c-gnome-settings-daemon-41.0/etc/xdg
```
`touchegg/touchegg.conf` It's not in any of these places.
It's in `/run/current-system/sw/share`
