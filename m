From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Mon, 10 Apr 2023 18:06:14 +0000
Message-ID: <219498.c1502130063@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1502130063
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think patching shouldnt bring too much maintainence burden as this patch only hardcodes path for wrapped gsettings.
looks like this kind of patching is done on some other kde packages like:
* [setting xwayland executable at kwin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/kwin/0002-xwayland.patch)
* [setting hwclock executable at plasma-desktop](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-desktop/hwclock-path.patch)
* [setting encfs and encfsctl executables at plasma-vault](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-vault/0001-encfs-path.patch)
* [setting cryfs executable at plasma-vault](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-vault/0002-cryfs-path.patch)
* [setting fusermount at plasma-vault](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-vault/0003-fusermount-path.patch)
.
.
.
