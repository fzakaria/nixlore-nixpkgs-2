From: "neitsab" <neitsab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 22.05 GUI installer's manual partition creation is ... broken
Date: Fri, 14 Mar 2025 23:17:09 +0000
Message-ID: <175608.c2725986993@nixpkgs.nixlore.dev>
In-Reply-To: <175608@nixpkgs.nixlore.dev>
References: <175608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175608#issuecomment-2725986993
X-GitHub-Login: neitsab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening with latest `nixos-gnome-24.11.715614.cdd2ef009676-x86_64-linux.iso`.

I went for manual partitioning to do an LVM install, but the installer keeps resetting the partitioning scheme every time I confirm the "Volume group creation".

Even after manually creating the VG, it doesn't recognize it despite recognizing the PV, and so I cannot proceed with the installation.

Found the relevant upstream issue: https://codeberg.org/Calamares/calamares/issues/2295

**Edit** : updated link to new upstream forge. Lots of other LVM-related issues there...
