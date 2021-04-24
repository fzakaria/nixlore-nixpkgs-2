From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: add patch for CVE-2020-17525
Date: Sat, 24 Apr 2021 21:35:02 +0000
Message-ID: <120562.c826156531@nixpkgs.nixlore.dev>
In-Reply-To: <120562@nixpkgs.nixlore.dev>
References: <120562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120562#issuecomment-826156531
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120562` at c94fa934 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- git-doc

  23 packages built successfully:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- cabal2nix
- dep2nix
- gitFull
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
- svn-all-fast-export
- svn2git
- svnfs
- vcstool

--------

Result of `nixpkgs-review pr 120562` at c94fa934 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- git-doc

  24 packages built successfully:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- cabal2nix
- dep2nix
- gitFull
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
- svn-all-fast-export
- svn2git
- svnfs
- vcstool

  60 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_ra_serf-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_ra_serf-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/rry5wfjn4qlnc3ki7aac4n6n0yggd36b-subversion-1.12.2/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/l51pwrmz0l3554dg2lrcmjp62dbvq8d5-subversion-1.12.2/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/g6yy37f52bvrsy7sb5k9gc13v1fiir50-subversion-1.12.2/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:98:0:
```
   |
98 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
