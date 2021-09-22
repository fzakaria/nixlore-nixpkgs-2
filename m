From: "mrckndt" <mrckndt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Wed, 22 Sep 2021 16:35:27 +0000
Message-ID: <138956.c925095161@nixpkgs.nixlore.dev>
In-Reply-To: <138956@nixpkgs.nixlore.dev>
References: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-925095161
X-GitHub-Login: mrckndt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar on both my Fedora Silverblue machine and NixOS machine the services are symlinked to the same location if that's what you mean.
```
(chapek9) ~ $ ls -l /var/lib/flatpak/exports/share/dbus-1/services/org.gnome.Geary.service
lrwxrwxrwx. 1 root root 99 21. Sep 02:30 /var/lib/flatpak/exports/share/dbus-1/services/org.gnome.Geary.service -> ../../../../app/org.gnome.Geary/current/active/export/share/dbus-1/services/org.gnome.Geary.service
```
