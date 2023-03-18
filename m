From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.gnome-disk-utility: clicking "About Disks" in `gnome-disks` menu segfaults
Date: Sat, 18 Mar 2023 18:55:34 +0000
Message-ID: <221886.c1474955222@nixpkgs.nixlore.dev>
In-Reply-To: <221886@nixpkgs.nixlore.dev>
References: <221886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221886#issuecomment-1474955222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce.

Do you have `services.udisks2.enable = true;` (enabled in GNOME by default)?

Otherwise you will need to rebuild your system with `udisks2` with debug symbols and get traceback with that.
