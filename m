From: "NoelGisler" <NoelGisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Drivers disables Wayland on GNOME-43
Date: Wed, 04 Jan 2023 00:31:19 +0000
Message-ID: <203355.c1370362110@nixpkgs.nixlore.dev>
In-Reply-To: <203355@nixpkgs.nixlore.dev>
References: <203355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203355#issuecomment-1370362110
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i managed to somewhat (hot)fix it:

```
  boot.kernelParams = ["nvidia_drm.modeset=1"];
```
brings the option back, but it's a lot jankier than i remember it and defenitely a lot jankier than on my AMD Laptop
nixpkg VSCode i.e. (i am 100% certain it worked before) is now just a white window that can't even be resized (weird graphical glitches), and Flatpak VSCode isn't perfect either
so use at your own risk
but hey, the button is back at least. maybe (hopefully) this will help the actually smart people locate and fix the Bug (and thereby the Jankieness) :)
