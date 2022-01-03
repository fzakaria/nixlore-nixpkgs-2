From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 23:12:17 +0000
Message-ID: <153364.c1004418441@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004418441
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you verify the contents of `$out/bin/pinta`?

```
cat result/bin/pinta
#! /nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e
export DOTNET_ROOT='/nix/store/piyv1kc67967z1yllif3jbhrac2rnahm-dotnet-runtime-6.0.0'
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/1igni7grm42gwyh4saj3x803mrcan9gd-gtk+3-3.24.30/lib'
export GIO_EXTRA_MODULES='/nix/store/1y4qcc5lxyiilc1zm562i3da16s0549z-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/1y4qcc5lxyiilc1zm562i3da16s0549z-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export XDG_DATA_DIRS='/nix/store/i74xq2idiqvhyji093ffipsa1xgx9vfz-Pinta-2.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/pl5m3xy871wwvyg6pd6n36m583c4h50y-gsettings-desktop-schemas-41.0/share/gsettings-schemas/gsettings-desktop-schemas-41.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/1igni7grm42gwyh4saj3x803mrcan9gd-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec "/nix/store/i74xq2idiqvhyji093ffipsa1xgx9vfz-Pinta-2.0/lib/Pinta/Pinta"  "$@"
```
