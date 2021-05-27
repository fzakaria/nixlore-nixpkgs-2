From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: update libtool to fix build on aarch64-darwin
Date: Thu, 27 May 2021 07:05:23 +0000
Message-ID: <124569.c849387894@nixpkgs.nixlore.dev>
In-Reply-To: <124569@nixpkgs.nixlore.dev>
References: <124569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124569#issuecomment-849387894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124569` at 364e6e63 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- git-doc
- gitFull

  23 packages built successfully:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- cabal2nix
- dep2nix
- gitSVN
- hydra-unstable
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- patroni
- perl530Packages.SVNSimple
- perl532Packages.SVNSimple
- python38Packages.pysvn
- ydiff (python38Packages.ydiff)
- python39Packages.pysvn
- python39Packages.ydiff
- rabbitvcs
- subversion
- subversionClient
- subversion_1_10
- svn-all-fast-export
- svn2git
- svnfs
- vcstool

--------

Result of `nixpkgs-review pr 124569` at 364e6e63 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- git-doc
- gitFull

  24 packages built successfully:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- cabal2nix
- dep2nix
- gitSVN
- hydra-unstable
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- patroni
- perl530Packages.SVNSimple
- perl532Packages.SVNSimple
- python38Packages.pysvn
- ydiff (python38Packages.ydiff)
- python39Packages.pysvn
- python39Packages.ydiff
- rabbitvcs
- rapidsvn
- subversion
- subversionClient
- subversion_1_10
- svn-all-fast-export
- svn2git
- svnfs
- vcstool

  80 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_ra_serf-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_ra_serf-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/aac2kkkac0mfd1v44xnrhdw8b8kgbml2-subversion-1.14.1/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/5ky53ccn5skdyjky5asv2fmakvhxfd6j-subversion-1.14.1/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/s9ymriqqwj0p2ynwdcj13vcvmilg2fs2-subversion-1.10.7/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dndqy1r8h0kcnd55895czs8lrpv8xqf4-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/x5kjng6iha7kcdm3p12fxfvzg09wizwc-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/x88j9slb7b6sybc4q5byrnqhryqacdfn-subversion-1.14.1/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:107:0:
```
    |
107 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
    | ^
```
