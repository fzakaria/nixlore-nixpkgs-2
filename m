From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Thu, 10 Jun 2021 08:17:22 +0000
Message-ID: <125354.c858415595@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-858415595
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's also trivial to grab a DTS file, adjust compatible string and use the NixOS mechanism.
> 
> It would appear that it is not trivial (or maybe I'm an idiot) since this only worked on RPI 4 when I tried it.

It depends on which kernel you try to apply it.

> 
> The older code is simpler and works with RPI 3 and 4. What was the motivation for the change?

It was a bit RPi specific since it only allowed applying binary overlays to *all* DTBs (edit: which was only applicable to `pkgs.device-tree_rpi` and `linuxPackages_rpiX`, not mainline Linux).
