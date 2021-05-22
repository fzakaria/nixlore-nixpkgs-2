From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 5.11.1 -> 5.12.1
Date: Sat, 22 May 2021 11:08:48 +0000
Message-ID: <124007.c846392603@nixpkgs.nixlore.dev>
In-Reply-To: <124007@nixpkgs.nixlore.dev>
References: <124007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124007#issuecomment-846392603
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124007` at 83bfa45e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- bareos
- gnome.gnome-documents
- samba4Full
- sambaFull
- xmonad_log_applet

  123 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- bedup (python38Packages.bedup)
- bees
- btrbk
- bubblemail
- buildah
- buildah-unwrapped
- calls
- cantata
- ...

  2 packages built successfully:

- btrfs-progs
- compsize

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/btrfs-progs/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
