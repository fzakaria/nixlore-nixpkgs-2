From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Fri, 10 Feb 2023 19:43:02 +0000
Message-ID: <215699.r1293873954@nixpkgs.nixlore.dev>
In-Reply-To: <215699@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#pullrequestreview-1293873954
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM with a minor nit.

My naive grep says `texinfo` might be directly used by a few packages. I'll try a local build on them and complain back if something fails.

List I found:  `R allegro5 asdf asdf_2_26 asdf_3_1 asymptote autoconf autoconf271 bashInteractive bashInteractiveFHS bashInteractive_5 bc binutils-unwrapped_2_38 blitz cgdb cgui chrony cmakeCurses cmakeWithGui cre2 docbook2x e2fsprogs ecl emacs emacs-gtk emacs-nox emacs28 emacs28-gtk emacs28-nox emacs28NativeComp emacsNativeComp ffmpeg ffmpeg-full ffmpeg-headless ffmpeg_4 ffmpeg_4-full ffmpeg_4-headless ffmpeg_5 ffmpeg_5-full ffmpeg_5-headless flex_2_5_35 foxtrotgps freetalk frr fswatch fuse2fs gama gauche gaucheBootstrap gcl gcl_2_6_13_pre gdb gengetopt gforth git git-doc gitFull gitSVN glibcInfo gnu-cobol gnupg gnupg24 gnuplot gnuplot_aquaterm gnuplot_qt gpgme groff guile-config guile-fibers guile-gcrypt guile-git guile-hall guile-json guile-lib guile-sqlite3 guile-ssh guile-xcb gxmessage heimdal idutils indent irods irods-icommands jellyfin-ffmpeg jffi ledger lepton-eda libheimdal liblouis libmikmod libredwg librep libtasn1 lilypond lilypond-unstable linuxdoc-tools lzlib macchanger mailutils marst maxima maxima-ecl mercury mitscheme mitschemeX11 monotone mpfi nano ne netmask notmuch ocrad octave octaveFull pinentry-rofi pinfo plzip poke ponysay proxysql pspp qemu qemu_full qemu_kvm qemu_test quickjs recode rocgdb rubber sawfish sbcl sbcl_2_0_8 sbcl_2_0_9 sbcl_2_1_1 sbcl_2_1_10 sbcl_2_1_11 sbcl_2_1_2 sbcl_2_1_9 sbcl_2_2_10 sbcl_2_2_11 sbcl_2_2_4 sbcl_2_2_6 sbcl_2_2_9 sbcl_2_3_0 sdcc sgx-sdk solfege speechd tahoe-lafs taler-exchange taler-merchant tangogps tarlz tinc_pre tinycc udunits wdiff wget2 wipefreespace wsjtx xboard xnee xprintidle-ng xzgv zsh`

Reviewed-by: trofi <trofi@users.noreply.github.com>
