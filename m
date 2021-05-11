From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*Packages: fix output selection (lib.get*)
Date: Tue, 11 May 2021 09:58:31 +0000
Message-ID: <122554.c838192009@nixpkgs.nixlore.dev>
In-Reply-To: <122554@nixpkgs.nixlore.dev>
References: <122554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122554#issuecomment-838192009
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122554` at 6b3b7940 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  465 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- bareos
- belle-sip
- betaflight-configurator
- bless
- cassandra_2_1
- cassandra_2_2
- clang-sierraHack
- clang-sierraHack-stdenv
- ...

  8494 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- R
- abcl
- accountsservice
- acsccid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- ...

  2 packages built successfully:

- clang (clang_7 ,llvmPackages.clang ,llvmPackages.libstdcxxClang ,llvmPackages_7.clang ,llvmPackages_7.libstdcxxClang)
- haskell.compiler.ghc8102BinaryMinimal

--------

Result of `nixpkgs-review pr 122554` at 6b3b7940 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  409 packages marked as broken and skipped:

- aldor
- atom-beta
- cassandra_2_1
- cassandra_2_2
- clang-sierraHack
- clang-sierraHack-stdenv
- darwin.binutils
- darwin.binutils-unwrapped
- darwin.binutilsNoLibc
- darwin.cctools
- ...

  2055 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- R
- Sylk
- _1password-gui
- abcl
- acsccid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aeon
- ...

  31 packages built successfully:

- accountsservice
- clightd
- colord
- colord-gtk
- gcr (gnome.gcr)
- gnome.gdm
- gnome2.GConf
- gnome2.gnome_vfs
- gvfs (gnome2.gvfs)
- gnupg (gnupg22)
- gpgme
- jsawk
- libblockdev
- libjcat
- libnma
- libsForQt5.polkit-qt (libsForQt515.polkit-qt ,plasma5Packages.polkit-qt)
- libsForQt514.polkit-qt
- lxqt.liblxqt
- modemmanager
- networkmanager
- pantheon.elementary-default-settings
- pantheon.switchboard-plug-security-privacy
- pcsclite
- plowshare
- polkit
- python38Packages.xapp
- python39Packages.xapp
- spidermonkey_78
- sysprof
- udisks (udisks2)
- volume_key
