From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Mon, 12 Apr 2021 21:25:12 +0000
Message-ID: <118269.c818248234@nixpkgs.nixlore.dev>
In-Reply-To: <118269@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#issuecomment-818248234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118269` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- attr
- tup

  5 packages failed to build and already failed to build on hydra master:

- android-file-transfer: log was empty
- cryfs: log was empty
- curlftpfs: log was empty
- svnfs: log was empty
- tmsu: log was empty

29 packages built:

- _9pfs
- acd-cli
- aefs
- afflib
- afuse
- archivemount
- avfs
- boxfs
- btfs
- darling-dmg
- dislocker
- dpt-rp1-py
- encfs
- exfat
- gitfs
- httpfs2
- hubicfuse
- ifuse
- jmtpfs
- libspectrum
- moosefs
- mp3fs
- python38Packages.fusepy
- python39Packages.fusepy
- romdirfs
- s3backer
- securefs
- squashfuse
- wdfs

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

_9pfs:

warning: EvalError
Cannot evaluate attribute ‘_9pfs’ in ‘/nix/store/5ir3f3lhhgxd8216m3p22w9s9q5idihj-nixpkgs’.
