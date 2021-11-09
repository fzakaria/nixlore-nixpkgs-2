From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_GNOME_Updates_(Mainly_41.0_=E2=86=92_41.1)?=
Date: Tue, 09 Nov 2021 15:55:09 +0000
Message-ID: <145211.c964284639@nixpkgs.nixlore.dev>
In-Reply-To: <145211@nixpkgs.nixlore.dev>
References: <145211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145211#issuecomment-964284639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs generated using https://github.com/jtojnar/what-changed:

* 9a6d28ca2228e0c84161cd9e9ca8988d4a12de33: sysprof: 3.42.0 → 3.42.1
	(https://ftp.gnome.org/pub/GNOME/sources/sysprof/3.42/sysprof-3.42.1.news)

	* Build fixes for close()/lseek() usage
	* Show recording time in local time instead of UTC
	* Improve resolving of symbols in presence of toolbox, flatpak,
	  and btrfs
	* Fix checking of paranoid state in Linux kernel
	* Updated translations

* 0e46b1874c05cedaa304b883a14c498890473f2b: simple-scan: 40.5 → 40.6
	(https://ftp.gnome.org/pub/GNOME/sources/simple-scan/40/simple-scan-40.6.news)

	* Add duplex scanning support for Canon DR-C240.
	* Add missing centered ADF source option from Brother driver.
	* Updated translations.

* 3e989324bc0111053b70bd487a5348f22f864e66: gnome-desktop: 41.0 → 41.1
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-desktop/41/gnome-desktop-41.1.news)
	- gnome-languages: Avoid passing NULL to newlocale
	- Avoid the use of `allow-none` for out parameters
	- Translation updates

* 005a9245c0fbdb9e2aabc516f1e199ecc5ae79b7: gnome-shell: 41.0 → 41.1
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-shell/41/gnome-shell-41.1.news)

	* Fix icon updates while hidden [Marco; !1983 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1983>]
	* Fix erratic scrolling in GTK apps [Christian, Carlos; !1993 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1993>, #4647 <https://gitlab.gnome.org/GNOME/gnome-shell/issues/4647>]
	* Fix GTK color picker support [Florian; !1990 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1990>]
	* Fix sound-file support in notifications [Florian; !1991 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1991>]
	* Fix high-contrast switches [Florian; !2000 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/2000>]
	* Only allow one extension prefs dialog at a time [Florian; #4564 <https://gitlab.gnome.org/GNOME/gnome-shell/issues/4564>]
	* Fixed crashes [Ray, Sebastian; !2004 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/2004>, !2014 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/2014>]
	* Misc. bug fixes and cleanups [Jonas, Florian, Jakub, Carlos; !1985 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1985>, !1998 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1998>,
	  !1996 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1996>, !1979 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1979>, !2007 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/2007>, !2010 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/2010>]

* 48c5d6bba2c74104f9705bec8d829b6d0cb78f9b: tracker-miners: 3.2.0 → 3.2.1
	(https://ftp.gnome.org/pub/GNOME/sources/tracker-miners/3.2/tracker-miners-3.2.1.news)
	* Fix files moving between hidden and non-hidden
	* Update nfo:fileName on content specific graphs too when moved
	* Update nfo:fileLastModified in content specific graphs
	* Add nfo:fileSize to the basic set of file info on the graph
	* Fix tracker-miner-fs-3 crash when finding internal SPARQL errors
	* Handle symlinks to directories as indexed folders better
	* Fix tracker-writeback support for musicbrainz release tags and artist
	* Fix duplicate entries on files created and instantly modified
	* Fix unintended double extraction with disc-generic extractor
	* Fixes for coverity warnings

* 58fcb7d14915acd2a9fca1feca97f3239d4b4a71: tracker: 3.2.0 → 3.2.1
	(https://ftp.gnome.org/pub/GNOME/sources/tracker/3.2/tracker-3.2.1.news)
	* Better, more understandable errors when parsing the ontology
	* Compare doubles with an epsilon in tests
	* Fixes for issues spotted by Coverity

	Translations: he, lv

* fbd2628ea6361060a37fa0f0378c5587c7202ec0: mutter: 41.0 → 41.1
	(https://ftp.gnome.org/pub/GNOME/sources/mutter/41/mutter-41.1.news)
	* Fix monitor screencast scanouts [Michel; !1914 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1914>]
	* dma-buf: Use alpha-less pixel formats where appropriate [Robert; !1810 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1810>]
	* wayland: Allow clients to maximize windows regardless of constraints
	  [Christian; !1997 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1997>]
	* Handle hotplug events without relevant changes more effectively
	  [Marco; !1964 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1964>]
	* Improve error reporting when startup fails [Jonas; !1994 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1994>]
	* dma-buf: Add support for ABGR and XBGR formats [Erfan; !1999 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1999>]
	* Fix X11 middle button emulation setting [José; !2000 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2000>]
	* Include server-side shadows in window screenshots [Robert; !1996 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1996>]
	* Don't change workspaces of unmanaged windows [Sebastian; !2003 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2003>]
	* Reset idletime when unplugging the power cable [Bastien; !2029 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2029>]
	* xwayland: Avoid unnecessary _NET_WM_STATE events [Dor; !2032 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2032>]
	* Fix videos in Firefox stuttering in overview [Robert; !2034 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2034>]
	* Don't use atomic mode setting for virtio_gpu driver [Jonas; !2040 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2040>]
	* Improve on-screen keyboard on X11 [Sebastian, Ray; !1955 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1955>, !2039 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2039>]
	* misc [Daniel, Jonas, Corentin, Robert; !1992 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1992>, !2007 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2007>, !2008 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2008>, !2026 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2026>, !2044 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2044>]
	* Fix text glitches after size changes [Sebastian; !2006 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2006>]
	* Fix reporting output rotation to xwayland [Olivier; !2050 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2050>]
	* wayland: Accept final preference of drop destination [Robert; !2043 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2043>]
	* Fix erratic scrolling in GTK apps [Carlos; gnome-shell#4647]
	* Fix tilt direction of pen/tablet inputs [Quytelda; !2065 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2065>]
	* Use b/w unicode for tablet mode OSD [Carlos; !2064 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2064>]
	* Fix negative paint volume offscreen effect [Sebastian; !2031 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2031>]
	* Only add paint volumes of mapped actors to stage clip [Robert; !2035 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/2035>]
	* Fix mapping tablet input to correct monitor [Jason; !1934 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1934>]
	* Misc. bug fixes and cleanups

* 3b9ef486bc182c278bc7b9ba89ae8571443e401f: gtk4: 4.4.0 → 4.4.1
	(https://ftp.gnome.org/pub/GNOME/sources/gtk/4.4/gtk-4.4.1.news)

	* input:
		- Fix compose data on bigendian systems
		- Accept long replacement strings for compose sequences

	* a11y:
		- Fix accessible relations for menu buttons
		- Fix accessible descriptions in some cases
		- Simplify atspi context a bit

	* Theme:
		- Improve styling for toggle buttons in toolbars

	*  gsk:
		- Avoid coordinate overflow with big text selections

	* GtkTextView:
		- Fix applying css properties such as
		  letterspacing, line decoration, font
		  features, etc
		- Improve grouping for undo
		- Invalidate Pango contexts when font settings change
		- Fix a crash

	* GtkFileChooser:
		- Fix handling of choices

	* GtkStackSwitcher:
		- Expand child buttons

	* GtkCalendar:
		- Fix day names for weeks that start on monday

	* GtkWindow:
		- Prefer menubars when handling F10

	* GtkFontButton:
		- Make sure the dialog is on the same display

	* X11:
		- Fix handling of randr events

	* Windows:
		- Fix DND coordinates
		- Fix build

	* macOS:
		- Fix handling of scale on macOS 12

	* build:
		- Fix detection of pre-compiled css files

* b2a6327167bed3c6b791a75c0a27a9c8272bd433: vte: 0.64.2 → 0.66.0
	(https://ftp.gnome.org/pub/GNOME/sources/vte/0.65/vte-0.65.91.changes)
	commit 757fc880364e5100dfaaea27d880ed488897b16b
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Mon Aug 16 11:07:40 2021 +0200

	    build: Remove left-over test

	    fixup! ba1e05c9ad34d0e48a823ad5a67b96baa166de24

	    Fixes: https://gitlab.gnome.org/GNOME/vte/-/issues/2507

	 src/meson.build | 6 ------
	 1 file changed, 6 deletions(-)

	commit 18d5d6b3f9631e41dd1fc322ace06634102d310b
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Sat Aug 14 21:47:27 2021 +0200

	(https://ftp.gnome.org/pub/GNOME/sources/vte/0.66/vte-0.66.0.changes)
	commit 956d3bbd265279c296c56d9fb5ada1fee94768ee
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Wed Sep 22 18:41:17 2021 +0200

	    build: Version 0.66.0

	 meson.build | 2 +-
	 1 file changed, 1 insertion(+), 1 deletion(-)

	commit b2423d2aaaf3da96c2d9ab782c1789bd8a32cc7d
	Author: Źmicier Turok <nashtlumach@gmail.com>
	Date:   Sat Sep 18 09:58:38 2021 +0000

	    Update Belarusian translation

	 po/be.po | 79 +++++++++++++++++++++++++++-------------------------------------
	 1 file changed, 33 insertions(+), 46 deletions(-)

	commit 6a2ec5f7960c15a4743aead98ec49bbc8c7af443
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Sun Aug 29 22:24:57 2021 +0200

	    emulation: Fix xterm window size request response

	    The parameters were accidentally swapped.

	    Fixes: https://gitlab.gnome.org/GNOME/vte/-/issues/2509
	    (cherry picked from commit 0178c1b0a3d2c162bfddcd161ab55f4ff79b1ab4)

	 src/vteseq.cc | 4 ++--
	 1 file changed, 2 insertions(+), 2 deletions(-)

	commit 3601d2dfae082d54ab47a50d0738cbb6b159c803
	Author: Takao Fujiwara <tfujiwar@redhat.com>
	Date:   Sat Aug 28 22:12:59 2021 +0200

	    widget: Adjust preedit position to GtkEntry

	    Fixes: https://gitlab.gnome.org/GNOME/vte/-/issues/339
	    (cherry picked from commit 8620b577303e60ef78efd6b66d9c79dcee579e39)

	 src/vte.cc | 2 +-
	 1 file changed, 1 insertion(+), 1 deletion(-)

	commit 5791f72343582a131acdfce1334415dbc12ad3f7
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Sat Aug 28 22:00:06 2021 +0200

	    vte.sh: Use PROMPT_COMMAND as an array when possible

	    Newer bash versions support PROMPT_COMMAND as an array. In this case,
	    add only the __vte_osc7 command to the array, instead of overwriting
	    the PROMPT_COMMAND with __vte_prompt_command.

	    Fixes: https://gitlab.gnome.org/GNOME/vte/-/issues/37
	    (cherry picked from commit e67d15735e1410e139f8e1943cc6ca728524c34d)

	 src/vte.sh.in | 31 ++++++++++++++++++++++++-------
	 1 file changed, 24 insertions(+), 7 deletions(-)

	commit f72e6b8caf6d1710040ff43cb2ba8dd719d34a41
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Sat Aug 28 21:18:52 2021 +0200

	    fonts: More metrics sanity checks

	    The pango font metrics for some fonts return a height lower than the
	    height measured from the U+0020..U+007E characters. Using the metrics
	    in this case may lead to the descenders getting cut off from characters
	    in the last line, depending on the padding available.

	    Change the code to only use the pango metrics when its height is at
	    least that of the measured characters.

	    Fixes: https://gitlab.gnome.org/GNOME/gnome-terminal/-/issues/340
	    (cherry picked from commit 6c24f146a0f6a3829e3d36a3c2c3601e638e3a50)

	 src/fonts-pangocairo.cc | 12 +++++++++++-
	 1 file changed, 11 insertions(+), 1 deletion(-)

	commit 4bf5eca3e3ec472a0b68e1122d3edf4e120b90a5
	Author: Christian Persch <chpe@src.gnome.org>
	Date:   Mon Aug 16 11:08:29 2021 +0200

	    build: Post release version bump

	 meson.build | 2 +-
	 1 file changed, 1 insertion(+), 1 deletion(-)

* 307c045a99350459b9690d8ff7aed365e065509b: vala: 0.54.2 → 0.54.3
	(https://ftp.gnome.org/pub/GNOME/sources/vala/0.54/vala-0.54.3.news)
	* Various improvements and bug fixes:
		- codegen: Actually free data when using "remove(_all)"
		  on GLib.Queue/(S)List [#1238 <https://gitlab.gnome.org/GNOME/vala/issues/1238>]
		- vala:
			+ Parameter following ellipsis parameter is not allowed [#1237 <https://gitlab.gnome.org/GNOME/vala/issues/1237>]
			+ More thorough check of ValueType and set CodeNode.error on failure
			+ Really check compatiblity of error types for delegate symbol
			+ Correctly output signature of callable throwing error
			+ Report error for non ErrorType in throws
			+ Implement CodeWriter.visit_foreach_statement()/visit_catch_clause()
		- parser: Make sure ErrorCodes are accessible as needed
		- girparser: Add support for "ref_/ref_sink_/unref_function"
		  metadata for classes [#1233 <https://gitlab.gnome.org/GNOME/vala/issues/1233>]
