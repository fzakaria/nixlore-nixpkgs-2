From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/17]_gnome:_3.38.0_=E2=86=92_3.38.1_stragglers?=
Date: Sat, 24 Oct 2020 04:13:58 +0000
Message-ID: <101528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few more changes

> e6b66c48bf5559a7903c126b80010af4af9d5201: mm-common: 1.0.1 → 1.0.2
> 	(https://ftp.gnome.org/pub/GNOME/sources/mm-common/1.0/mm-common-1.0.2.news)
> 	mm-common 1.0.2 (2020-09-25)
> 	
> 	* util/doc-install.pl: Update for Doxygen >= 1.8.16
> 	  (Kjell Ahlstedt)
> 	* doc-reference.py: Don't include DESTDIR in the DevHelp base path
> 	  (Kjell Ahlstedt) Issue [#2](https://gitlab.gnome.org/GNOME/mm-common/issues/2) (Mart Raudsepp)
> 	* dist-build-scripts.py: Remove files from distribution, if requested
> 	  (Kjell Ahlstedt)
> 	
> 	
> 	
> 72ac086be52f1c42854b2a4328ced9771ac48c04: tracker-miners: 3.0.0 → 3.0.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/tracker-miners/3.0/tracker-miners-3.0.1.news)
> 	NEW in 3.0.1 - 2020-10-02
> 	=========================
> 	  * Fix moving files and directories leaving stale data
> 	  * Better handling of faulty SPARQL from tracker-extract
> 	  * Fix chromaprint tag extraction in gstreamer extractor causing
> 	    bad SPARQL.
> 	  * Reference Discourse instead of the mailing list
> 	  * Forward tracker-extract state
> 	  * Use specific Meson options to enable debug flags
> 	  * Fix stop words location when building with system Tracker
> 	  * Small libtracker-miners-common clean ups
> 	  * Check for malloc_trim function being available
> 	  * Fixes for Coverity warnings
> 	  * Compiler warning fixes
> 	
> 	Translations: fr, fur, he, nl, sk
> 	
> 	
> d5bb67bc092b7cd8a05e029a988cee87dd547c71: tracker: 3.0.0 → 3.0.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/tracker/3.0/tracker-3.0.1.news)
> 	NEW in 3.0.1 - 2020-10-02
> 	=========================
> 	  * Reference Discourse instead of the mailing list
> 	  * Use specific Meson options to enable debug flags
> 	  * Reduce in use by TrackerSparqlStatement
> 	  * Fix tracker:title-sort
> 	  * Fix stale graphs with WITH clauses
> 	  * Cleanup libtracker-common
> 	  * Several fixes for Coverity warnings
> 	  * More tests
> 	  * Build fixes
> 	
> 	Translations: he, nl, pt, sk
> 	
> 	
> a6553d5882fca30ecfe49058197224f26eb3b4e9: sysprof: 3.38.0 → 3.38.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/sysprof/3.38/sysprof-3.38.1.news)
> 	Overview of changes in Sysprof 3.38.1
> 	=====================================
> 	
> 	 * Support for translating paths to binary symbols has been improved when using
> 	   Btrfs subvolumes.
> 	 * Build system fixes
> 	 * Fixes for sysprof_capture_reader_list_files() to match expectations
> 	 * Load proper speedtrack library in LD_PRELOAD
> 	 * **Fixes when generating pkg-config files** [just some ugly meson hacks [!38](https://gitlab.gnome.org/GNOME/sysprof/-/merge_requests/38) [!39](https://gitlab.gnome.org/GNOME/sysprof/-/merge_requests/39)]
> 	 * Fixes when using musl libc
> 	 * Translation updates
> 	
> 	
> 1e0b649bef2991f83c25db20ce312252db4e8a75: librsvg: 2.50.0 → 2.50.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.50/librsvg-2.50.1.news)
> 	Version 2.50.1
> 	
> 	- [#615](https://gitlab.gnome.org/GNOME/librsvg/issues/615): SVG2: Support a chain of uri() filters in the "filter" property
> 	  (John Ledbetter, Sven Neumann).
> 	
> 	- [#483](https://gitlab.gnome.org/GNOME/librsvg/issues/483): Support CSS selectors for attribute matching, like rect[attr^="prefix"]
> 	
> 	- [#554](https://gitlab.gnome.org/GNOME/librsvg/issues/554): Fixed the geometry_for_layer() APIs to not ignore the passed viewport.
> 	
> 	- Fixed CSS "import" so it allows only files from the same base directory
> 	  (Lars Schmertmann).
> 	
> 	- [#623](https://gitlab.gnome.org/GNOME/librsvg/issues/623) - The pkg-config files (*.pc) do not define the 'svgz_supported' and
> 	  'css_supported' variables anymore.  These variables were hardcoded
> 	  to 'true' and unchanged since 2011.
> 	
> 	- [#624](https://gitlab.gnome.org/GNOME/librsvg/issues/624) - The source repository no longer produces a librsvg-uninstalled.pc file.
> 	
> 	
> bc3dd58bc8ca62e3c9fc2071360e8ecc1033dabf: gjs: 1.66.0 → 1.66.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/gjs/1.66/gjs-1.66.1.news)
> 	Version 1.66.1
> 	--------------
> 	
> 	- Closed bugs and merge requests:
> 	
> 	  * Throws on Unsupported caller allocates [[!495](https://gitlab.gnome.org/GNOME/gjs/merge_requests/495), Marco Trevisan]
> 	  * arg: Fix MIN/MAX safe big integer limits [[!492](https://gitlab.gnome.org/GNOME/gjs/merge_requests/492), Marco Trevisan]
> 	  * Fix leak when virtual function is unimplemented [[!498](https://gitlab.gnome.org/GNOME/gjs/merge_requests/498), Evan Welsh]
> 	  * Cannot compile GJS 1.66.0 on macOS with llvm/clang 10.0.1 [[#347](https://gitlab.gnome.org/GNOME/gjs/issues/347), [!499](https://gitlab.gnome.org/GNOME/gjs/merge_requests/499),
> 	    Marc-Antoine Perennou]
> 	  * console: fix typo in command-line option [[!500](https://gitlab.gnome.org/GNOME/gjs/merge_requests/500), Andy Holmes]
> 	  * Prevent passing null pointers when not nullable [[!503](https://gitlab.gnome.org/GNOME/gjs/merge_requests/503), Evan Welsh]
> 	  * Passing fundamentals to functions no longer works [[#353](https://gitlab.gnome.org/GNOME/gjs/issues/353), [!506](https://gitlab.gnome.org/GNOME/gjs/merge_requests/506), Evan Welsh]
> 	
> 	- Fixed examples/clutter.js to work with more recent Clutter [Philip Chimento]
> 	
> 	
> 4df18b79f10f0aff0802f3c8a0cf8ad16b169891: gcr: 3.36.0 → 3.38.0
> 	(https://ftp.gnome.org/pub/GNOME/sources/gcr/3.37/gcr-3.37.91.news)
> 	gcr 3.37.91:
> 	- meson: missing dependency on generated oids header [[GNOME/gcr#48](https://gitlab.gnome.org/GNOME/gcr/issues/48), [GNOME/gcr!57](https://gitlab.gnome.org/GNOME/gcr/merge_requests/57)]
> 	- Correct display of key usage extensions [[GNOME/gcr#47](https://gitlab.gnome.org/GNOME/gcr/issues/47), [GNOME/gcr!56](https://gitlab.gnome.org/GNOME/gcr/merge_requests/56)]
> 	- meson: Correctly set internal vapi dependencies [[GNOME/gcr!55](https://gitlab.gnome.org/GNOME/gcr/merge_requests/55)]
> 	- Cleanup GType boilerplate [[GNOME/gcr!53](https://gitlab.gnome.org/GNOME/gcr/merge_requests/53)]
> 	- gck: Fixed test failures [[GNOME/gcr#42](https://gitlab.gnome.org/GNOME/gcr/issues/42), [GNOME/gcr!51](https://gitlab.gnome.org/GNOME/gcr/merge_requests/51), [GNOME/gcr!52](https://gitlab.gnome.org/GNOME/gcr/merge_requests/52)]
> 	- Updated translations
> 	
> 	
> 	
> 	(https://ftp.gnome.org/pub/GNOME/sources/gcr/3.38/gcr-3.38.0.news)
> 	gcr 3.38.0:
> 	- No changes from 3.37.91
> 	
> 	
> 60df789c064d8ebe8087d5cd2c87341e184d0108: gnome-builder: 3.38.0 → 3.38.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-builder/3.38/gnome-builder-3.38.1.news)
> 	==============
> 	Version 3.38.1
> 	==============
> 	
> 	 • Fix block font to load with recent fontconfig
> 	 • Fix eslint to support typescript
> 	 • Reduce delay in showing hover tooltips on code
> 	 • Fix various runtime warnings
> 	 • Fix running project after rebuild
> 	 • Update templates to use 3.38 SDKs
> 	 • Translation updates
> 	
> 	
> 9da22e00395521f9f36dd35e9fb2b01bffead3dc: gnome3.sushi: 3.34.0 → 3.38.0
> 	(https://ftp.gnome.org/pub/GNOME/sources/sushi/3.38/sushi-3.38.0.news)
> 	3.38.0
> 	======
> 	
> 	- Fix build when Wayland is disabled (Ting-Wei Lan)
> 	- **Make X11 and Wayland configurable at build time** ([!12](https://gitlab.gnome.org/GNOME/sushi/merge_requests/12), David Heidelberg) [actually [!13](https://gitlab.gnome.org/GNOME/sushi/-/merge_requests/13) and it is just different variants of GTK)
> 	- Sync font-widget with gnome-font-viewer
> 	- Fix various meson build issues
> 	- Sandbox webkitgtk
> 	- Fix crash caused by the lack of getters for viewers' properties
> 	
> 	
> 116668cdc87c325d92ed49f9a6fe3c9ffeb8260d: gnome3.gnome-panel: 3.37.1 → 3.38.0
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-panel/3.38/gnome-panel-3.38.0.news)
> 	Version 3.38.0
> 	==============
> 	- Fix ssh/sftp bookmarks in Places menu. ([#27](https://gitlab.gnome.org/GNOME/gnome-panel/issues/27))
> 	- Updated translations.
> 	
> 	
> 9961fabb994dcc9f2debe50507452ae7449b2b5c: gnome3.gnome-flashback: 3.37.2 → 3.38.0
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-flashback/3.37/gnome-flashback-3.37.3.news)
> 	Version 3.37.3
> 	==============
> 	- Update lock screen window on monitor changes. ([LP:#1891855](https://bugs.launchpad.net/launchpad/+bug/1891855))
> 	- Don't lock screen on suspend if automatic screen lock
> 	  is disabled. ([LP:#1891681](https://bugs.launchpad.net/launchpad/+bug/1891681))
> 	- Updated translations. ([LP:#1882531](https://bugs.launchpad.net/launchpad/+bug/1882531))
> 	
> 	
> 	
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-flashback/3.38/gnome-flashback-3.38.0.news)
> 	Version 3.38.0
> 	==============
> 	- Configure systemd session using a drop-in.
> 	- Get session path from logind manager. ([#67](https://gitlab.gnome.org/GNOME/gnome-flashback/issues/67))
> 	- Updated translations.
> 	
> 	
> 157865250fbb037552126bcd531b651f9f4f0054: gnome3.gnome-applets: 3.37.2 → 3.38.0
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-applets/3.38/gnome-applets-3.38.0.news)
> 	Version 3.38.0
> 	==============
> 	- Create sticky notes file per-applet. ([!61](https://gitlab.gnome.org/GNOME/gnome-applets/merge_requests/61))
> 	- Updated translations.
> 	
> 	
> f084d8e5a90a3cf0480fb6c024c312a8005bef27: gnome3.gdm: 3.38.0 → 3.38.1
> 	(https://ftp.gnome.org/pub/GNOME/sources/gdm/3.38/gdm-3.38.1.news)
> 	==============
> 	Version 3.38.1
> 	==============
> 	- **Fix bug leading to users /etc/gdm/custom.conf getting overwritten on nvidia systems.** [patch removed]
> 	- Fix typo in comment
> 	- Translation updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101528
base-commit: 1e314c363d6c477200f14a4b9bfc5df6833552fd
