From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 19:22:03 +0000
Message-ID: <197188.c1320951962@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320951962
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify:

1. Run nautilus
2. Nothing happens for 4s
3. Nautilus window is drawn with normal, but home folder is empty, right bottom there's "Loading...", the indicator is not moving
4. After 14s the home folder icons are present

F5 -> Seems to be the same time as 4.
Switching the folder is slow as well, but it seems to be connected to the folder content. Folders with less content open faster, folders with more content open slower.

I use a NVMe SSD. I have `gnome.adwaita-icon-theme` in `systemPackages`.
