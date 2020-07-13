From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 13 Jul 2020 10:55:55 +0000
Message-ID: <89542.c657489561@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-657489561
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this 20.03 or unstable? I use unstable and I just made use of smb:// yesterday... all the other protocols were present also.

Thanks for the response. Here's the version information
```
onny@tuxzentrale ~> nix-channel --list
nixos https://nixos.org/channels/nixos-20.03

onny@tuxzentrale ~> nautilus --version

** (org.gnome.Nautilus:24448): WARNING **: 12:55:14.895: Error on getting connection: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker1 was not provided by any .service files

(org.gnome.Nautilus:24448): dbind-WARNING **: 12:55:14.930: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
GNOME nautilus 3.34.2
onny@tuxzentrale ~> 
```
