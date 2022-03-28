From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy-bin: 1.0.56 -> 1.0.72
Date: Mon, 28 Mar 2022 14:38:11 +0000
Message-ID: <158365.rc836506071@nixpkgs.nixlore.dev>
In-Reply-To: <158365.patch.37af56dc3621@nixpkgs.nixlore.dev>
References: <158365@nixpkgs.nixlore.dev> <158365.patch.37af56dc3621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158365#discussion_r836506071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -1,48 +1,70 @@
> [...]
> +, bash, coreutils, dosfstools, exfat, gawk, gnugrep, gnused, hexdump, parted
> +, procps, util-linux, which, xz
> +, withCryptsetup ? false, cryptsetup ? null
> +, withXfs ? false, xfsprogs ? null
> +, withExt4 ? false, e2fsprogs ? null
> +, withNtfs ? false, ntfs3g ? null
> +, withGtk3 ? false, gtk3 ? null
> +, withQt5 ? false, qt5 ? null

```suggestion
, withCryptsetup ? false, cryptsetup
, withXfs ? false, xfsprogs
, withExt4 ? false, e2fsprogs
, withNtfs ? false, ntfs3g
, withGtk3 ? false, gtk3
, withQt5 ? false, qt5
```
not necessary
