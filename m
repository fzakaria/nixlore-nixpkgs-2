From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Fri, 30 Apr 2021 09:50:36 +0000
Message-ID: <121247.c829979935@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#issuecomment-829979935
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121247` at b81b9ba6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  297 packages marked as broken and skipped:

- globalplatform
- gnokii
- gnome3.gnome-books
- gnome3.gnome-documents
- gnuradio3_7Packages.gsm
- gppcscconnectionplugin
- gpshell
- hash-slinger
- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- ...

  1 package failed to build:

- moneyplex <https://gist.github.com/16093c301313bfc93c508e921a626a0c>

  742 packages skipped due to time constraints:

- AusweisApp2
- acsccid
- adapta-gtk-theme
- aeon
- aerc
- afew
- ajour
- almanah
- alot (python38Packages.alot)
- amarok (amarok-kf5)
- ...

  50 packages built successfully:

- cosign
- gcr (gnome3.gcr)
- git-remote-gcrypt
- git-secret
- gitRepo
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gvfs (gnome2.gvfs)
- libgdata (gnome3.libgdata)
- gnupg (gnupg22)
- gnupg1 (gnupg1compat)
- gpgme
- hexio
- keychain
- leiningen
- libblockdev
- libnma
- libsForQt5.grantleetheme (libsForQt515.grantleetheme ,plasma5Packages.grantleetheme)
- libsForQt5.kaccounts-integration (libsForQt515.kaccounts-integration ,plasma5Packages.kaccounts-integration)
- libsForQt5.kcmutils (libsForQt515.kcmutils ,plasma5Packages.kcmutils)
- libsForQt5.kdeclarative (libsForQt515.kdeclarative ,plasma5Packages.kdeclarative)
- libsForQt5.kdesignerplugin (libsForQt515.kdesignerplugin ,plasma5Packages.kdesignerplugin)
- libsForQt5.kio (libsForQt515.kio ,plasma5Packages.kio)
- libsForQt5.knewstuff (libsForQt515.knewstuff ,plasma5Packages.knewstuff)
- libsForQt5.knotifyconfig (libsForQt515.knotifyconfig ,plasma5Packages.knotifyconfig)
- libsForQt5.kpimtextedit (libsForQt515.kpimtextedit ,plasma5Packages.kpimtextedit)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt514.kcmutils
- libsForQt514.kdeclarative
- libsForQt514.kio
- libsForQt514.kwallet
- libsForQt514.qgpgme
- nice-dcv-client
- open-ecard
- pass
- pcsclite
- perl530Packages.pcscperl
- perl532Packages.GnuPGInterface
- perl532Packages.pcscperl
- python38Packages.btchip
- python38Packages.emv
- python38Packages.pypass
- python38Packages.pysatochip
- python38Packages.pyscard
- python39Packages.emv
- python39Packages.pysatochip
- python39Packages.pyscard
- udisks (udisks2)
- volume_key
- yadm

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/pcsclite/default.nix:25:15:
```
   |
25 |   patches = [ ./no-dropdir-literals.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/pcsclite/default.nix:63:3:
```
   |
63 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121247` at b81b9ba6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  293 packages marked as broken and skipped:

- globalplatform
- gnokii
- gnome3.gnome-books
- gnome3.gnome-documents
- gnuradio3_7Packages.gsm
- gppcscconnectionplugin
- gpshell
- kstars
- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- ...

  688 packages skipped due to time constraints:

- AusweisApp2
- acsccid
- adapta-gtk-theme
- aerc
- afew
- ajour
- almanah
- alot (python38Packages.alot)
- appimagekit
- aptly
- ...

  50 packages built successfully:

- cosign
- gcr (gnome3.gcr)
- git-remote-gcrypt
- git-secret
- gitRepo
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gvfs (gnome2.gvfs)
- libgdata (gnome3.libgdata)
- gnupg (gnupg22)
- gnupg1 (gnupg1compat)
- gpgme
- hexio
- keychain
- leiningen
- libblockdev
- libnma
- libsForQt5.grantleetheme (libsForQt515.grantleetheme ,plasma5Packages.grantleetheme)
- libsForQt5.kaccounts-integration (libsForQt515.kaccounts-integration ,plasma5Packages.kaccounts-integration)
- libsForQt5.kcmutils (libsForQt515.kcmutils ,plasma5Packages.kcmutils)
- libsForQt5.kdeclarative (libsForQt515.kdeclarative ,plasma5Packages.kdeclarative)
- libsForQt5.kdesignerplugin (libsForQt515.kdesignerplugin ,plasma5Packages.kdesignerplugin)
- libsForQt5.kio (libsForQt515.kio ,plasma5Packages.kio)
- libsForQt5.knewstuff (libsForQt515.knewstuff ,plasma5Packages.knewstuff)
- libsForQt5.knotifyconfig (libsForQt515.knotifyconfig ,plasma5Packages.knotifyconfig)
- libsForQt5.kpimtextedit (libsForQt515.kpimtextedit ,plasma5Packages.kpimtextedit)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt514.kcmutils
- libsForQt514.kdeclarative
- libsForQt514.kio
- libsForQt514.kwallet
- libsForQt514.qgpgme
- nice-dcv-client
- open-ecard
- pass
- pcsclite
- perl532Packages.GnuPGInterface
- perl532Packages.pcscperl
- python38Packages.btchip
- python38Packages.emv
- python38Packages.pypass
- python38Packages.pysatochip
- python38Packages.pyscard
- python39Packages.btchip
- python39Packages.emv
- python39Packages.pysatochip
- python39Packages.pyscard
- udisks (udisks2)
- volume_key
- yadm
