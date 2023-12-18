From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware not working due to missing board-link directory
Date: Mon, 18 Dec 2023 15:11:48 +0000
Message-ID: <241413.c1860770067@nixpkgs.nixlore.dev>
In-Reply-To: <241413@nixpkgs.nixlore.dev>
References: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1860770067
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue persists with an ender3v2 neo
```
[root@nixos-3dprint-raspi:~]# klipper-flash-ender3 
make: Entering directory '/nix/store/8wzv1hfgxxpc9lnw2k3dry9mnknmwfga-source'
sh: line 1: /nix/store/3lg1pd1977ada1jknsa0jai5lijlimwi-klipper-firmware-ender3-unstable-2023-11-16/board-link: Read-only file system
Makefile:103: /nix/store/3lg1pd1977ada1jknsa0jai5lijlimwi-klipper-firmware-ender3-unstable-2023-11-16/board-link: No such file or directory
make: *** [Makefile:101: /nix/store/3lg1pd1977ada1jknsa0jai5lijlimwi-klipper-firmware-ender3-unstable-2023-11-16/board-link] Error 1
make: Leaving directory '/nix/store/8wzv1hfgxxpc9lnw2k3dry9mnknmwfga-source'
```

If I understand [this post](https://www.obico.io/blog/install-klipper-ender-3/) correctly the board should support flashing, they do it there the manual way.
