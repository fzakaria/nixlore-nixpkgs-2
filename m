From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Sun, 14 Mar 2021 02:05:44 +0000
Message-ID: <116050.c798819806@nixpkgs.nixlore.dev>
In-Reply-To: <116050@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#issuecomment-798819806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

635e5388ad1aa8cb0f020a373c4e032089ef0cd2: gnome3.yelp-xsl: 3.38.1 -> 3.38.3
	(https://ftp.gnome.org/pub/GNOME/sources/yelp-xsl/3.38/yelp-xsl-3.38.2.news)
	3.38.2
	======
	* Updated translations:
	  pt_BR (Juliano de Souza Camargo)

	(https://ftp.gnome.org/pub/GNOME/sources/yelp-xsl/3.38/yelp-xsl-3.38.3.news)
	3.38.3
	======
	* Updated translations:
	  be    (Źmicier Turok)
	  nb    (Kjartan Maraas)

2c5b24708e22408edbafad43625369e0a4c0309d: gnome3.yelp: 3.38.1 -> 3.38.3
	(https://ftp.gnome.org/pub/GNOME/sources/yelp/3.38/yelp-3.38.2.news)
	3.38.2
	======
	* Fix crash when reloading local document (Michael Catanzaro)

	(https://ftp.gnome.org/pub/GNOME/sources/yelp/3.38/yelp-3.38.3.news)
	3.38.3
	======
	* Updated translations:
	  be    (Źmicier Turok)

f7f28dbb000092d6bf4a57684c7c41721f7905fc: gnome3.tracker-miners: 3.0.1 -> 3.0.4
	“gnome3.tracker-miners” is an alias
1eb81e2254bc3fba077ed688563c864924f35cf3: gnome3.tracker: 3.0.1 -> 3.0.3
	“gnome3.tracker” is an alias
9e203d1684f6ad925845aaf3a7fcf4a118ba38d9: gnome3.simple-scan: 3.38.1 -> 3.38.2
	(https://ftp.gnome.org/pub/GNOME/sources/simple-scan/3.38/simple-scan-3.38.2.news)
	Overview of changes in simple-scan 3.38.2
	~~~~~~~~~~~~~~
	Released: 2020-12-08

	  * Add new text resolution 200 dpi [#175 <https://gitlab.gnome.org/GNOME/simple-scan/issues/175>].
	  * Fix crash when scanning on Lexmark MFP.
	  * Display an error, when no documents found in the feeder during start scanning [#195 <https://gitlab.gnome.org/GNOME/simple-scan/issues/195>].
	  * Do not use is_inhibited() as it is not reliable, check the cookie value instead.
	  * Updated translations.

5ce011dd77b6784c3343e452f313478a672a4208: gnome3.mutter: 3.38.2 -> 3.38.3
	(https://ftp.gnome.org/pub/GNOME/sources/mutter/3.38/mutter-3.38.3.news)
	3.38.3
	======
	* xwayland: Set xrandr primary output [Aleksandr; !1638 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1638>]
	* Disable CRTCs if there is no monitor [Kai-Heng; !1561 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1561>]
	* Fixed crashes [Olivier, Jonas; !1650 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1650>]
	* Misc. bug fixes [Marc-Antoine, Carlos; !1668 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1668>, !1655 <https://gitlab.gnome.org/GNOME/mutter/merge_requests/1655>]

	Contributors:
	  Jonas Ådahl, Kai-Heng Feng, Olivier Fourdan, Carlos Garnacho,
	  Aleksandr Mezin, Marc-Antoine Perennou

	Translators:
	  Kjartan Maraas [nb], Juliano de Souza Camargo [pt], Florentina Mușat [ro]

f8efe4c800583e4d56727b2a5c4c1bdb3868c18c: gupnp: 1.2.0 -> 1.2.4
	(https://ftp.gnome.org/pub/GNOME/sources/gupnp/1.2/gupnp-1.2.1.news)
	1.2.1
	=====
	- Fix a deadlock when cancelling an action
	- Do not call-back a cancelled action
	- Fix public dependencies

	Bugs fixed in this release:
	 - https://gitlab.gnome.org/GNOME/gupnp/issues/7

	All contributors to this release:
	 - Jens Georg <mail@jensge.org>

	(https://ftp.gnome.org/pub/GNOME/sources/gupnp/1.2/gupnp-1.2.2.news)
	1.2.2
	=====
	- Fix macOS dylib versioning
	- Fix endless loop on early notify
	- Several documentation fixes
	- Implement version-independent type registration in ResourceFactory
	- Fix an issue with implementation of the depracted functions
	- Fix an issue with including net/if.h and linux/if.h
	- Add async introspection functions matching the usual GIO function pattern
	- Go through main loop if introspection fails before the actual network request
	- Bump required GLib version to 2.58

	Bugs fixed in this release:
	 - https://bugzilla.gnome.org/show_bug.cgi?id=764498
	 - https://gitlab.gnome.org/GNOME/gupnp/issues/5
	 - https://gitlab.gnome.org/GNOME/gupnp/issues/6
	 - https://gitlab.gnome.org/GNOME/gupnp/issues/8

	All contributors to this release:
	 - Jens Georg <mail@jensge.org>
	 - Fabrice Fontaine <fontaine.fabrice@gmail.com>
	 - Tom Schoonjans <Tom.Schoonjans@diamond.ac.uk>

	(https://ftp.gnome.org/pub/GNOME/sources/gupnp/1.2/gupnp-1.2.3.news)
	1.2.3
	=====
	- Attention: Requires GSSDP 1.2.3!
	- Always build the gupnp-binding-tool manpage
	- Fix meson build on Windows
	- Fix context creation for tests across different platforms
	- Fix static linking issue caused by libguul subproject
	- Add mitigations for CVE-2020-12695 (CallStranger)
	- Implement UDA 2.0 April 17 2020 Addendum (Patial fix for CVE-2020-12695)

	Bugs fixed in this release:
	 - https://gitlab.gnome.org/GNOME/gupnp/issues/15
	 - https://gitlab.gnome.org/GNOME/gupnp/issues/16

	All contributors to this release:
	 - Jens Georg <mail@jensge.org>
	 - soiamsoNG <83182235@qq.com>
	 - Peter Seiderer <ps.report@gmx.net>
	 - Jan-Michael Brummer <jan.brummer@tabos.org>
	 - Mart Raudsepp <leio@gentoo.org>

	(https://ftp.gnome.org/pub/GNOME/sources/gupnp/1.2/gupnp-1.2.4.news)
	1.2.4
	=====
	- Fix subscription check on V6 link-local addresses
	- Add autofree function for GUPnPServiceProxyAction

	All contributors to this release:
	 - Jens Georg <mail@jensge.org>

8ac4fc7b1773a723b0042bec724f41eecf4ef099: pangomm: 2.42.1 -> 2.42.2
	(https://ftp.gnome.org/pub/GNOME/sources/pangomm/2.42/pangomm-2.42.2.news)
	2.42.2 (stable):

	The tarball for 2.42.2 has been created with 'meson dist'.
	If you build with Autotools from the tarball, please read the relevant
	part of the README file.

	Build:
	* Use __declspec(dllexport) when building with Visual Studio
	  (Chun-wei Fan) Merge request !14 <https://gitlab.gnome.org/GNOME/pangomm/merge_requests/14>, !17 <https://gitlab.gnome.org/GNOME/pangomm/merge_requests/17>
	* Meson build: Avoid some recompilations
	  (Kjell Ahlstedt)
	* Meson build: Better error message if trying to build with
	  maintainer-mode=false when true is necessary
	  (Kjell Ahlstedt) Issue #6 <https://gitlab.gnome.org/GNOME/pangomm/issues/6> (Rasmus Thomsen)
	* Meson build: Set default value of the 'warnings' option to 'min'
	  (Kjell Ahlstedt)
	* Improve NMake support
	  (Chun-wei Fan)
	* Improve Visual Studio support
	  (Chun-wei Fan) Merge request !14 <https://gitlab.gnome.org/GNOME/pangomm/merge_requests/14>, !18 <https://gitlab.gnome.org/GNOME/pangomm/merge_requests/18>
	* docs/reference/: Update for Doxygen >= 1.8.16
	  (Kjell Ahlstedt)
	* Meson build: Fix versioning on macOS
	  (Kjell Ahlstedt) Pull request libsigcplusplus#65 (Tom Schoonjans)

c7afa44badb49235fdee18e5a64f65e9dd25aef9: gtkmm: 3.24.2 -> 3.24.3
	Attribute “gtkmm” does not exist
6f54e711a845ed94d374849c04ae7a4042a3ff57: gnome3.gnome-shell: 3.38.2 -> 3.38.3
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-shell/3.38/gnome-shell-3.38.3.news)
	3.38.3
	======
	* Fix disappearing app grid [Georges; !1532 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1532>]
	* Fix screenshots of unredirected fullscreen windows on X11
	  [Jonas, LuK1337; !1536 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1536>, !1552 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1552>]
	* Fix storing VPN secrets [Sebastian; !1535 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1535>]
	* Fix glitches in overview transitions [Jonas, Ivan; !1564 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1564>, !1550 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1550>]
	* Improve login screen accessibility [Mike; !1567 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1567>]
	* Fixed crashes [Jonas; !1540 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1540>]
	* Misc. bug fixes and cleanups [Florian, Jonas, Ivan;
	  !1530 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1530>, !1531 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1531>, !1541 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1541>, !1548 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1548>, !1551 <https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1551>]

	Contributors:
	  Jonas Ådahl, Mike Gerow, Sebastian Keller, LuK1337, Ivan Molodetskikh,
	  Florian Müllner, Georges Basile Stavracas Neto

	Translators:
	  Florentina Mușat [ro], Kjartan Maraas [nb]

93151f857a7b02376a00a27f5d653a5e3d738abc: gnome3.gnome-maps: 3.38.2 -> 3.38.4
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-maps/3.38/gnome-maps-3.38.3.news)
	3.38.3 - Jan 9, 2021
	=========================

	Changes since 3.38.2
	 - Fix a bug where place details gets lost after searching again for the same
	   place

	Added/updated/fixed translations
	 - Norwegian Bokmål

	All contributors to this release
	Kjartan Maraas <kmaraas@gnome.org>
	Marcus Lundblad <ml@update.uu.se>

	(https://ftp.gnome.org/pub/GNOME/sources/gnome-maps/3.38/gnome-maps-3.38.4.news)
	3.38.4 - Feb 12, 2021
	=========================

	Changes since 3.38.3
	 - Fix a bug resulting in writing a broken last view position on exit in
	   some circumstances
	 - Fix a bug preventing wrapping around at the date line with dark tiles
	 - Fix a bug causing hanging in cases when dragging around route markers

	Added/updated/fixed translations
	 - Norwegian Bokmål

	All contributors to this release
	Kjartan Maraas <kmaraas@gnome.org>
	Marcus Lundblad <ml@update.uu.se>

44c05e630a44eeb27daa9d58f391b4254672e5ed: gnome3.gnome-initial-setup: 3.38.2 -> 3.38.4
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-initial-setup/3.38/gnome-initial-setup-3.38.3.news)
	3.38.3
	------

	* Translation updates:
	 - Norwegian Bokmål
	 - Romanian

	(https://ftp.gnome.org/pub/GNOME/sources/gnome-initial-setup/3.38/gnome-initial-setup-3.38.4.news)
	3.38.4
	------

	* Fix a small memory leak in timezone page. (#119 <https://gitlab.gnome.org/GNOME/gnome-initial-setup/issues/119>)

487eede06675b305717d168ef4bed9bb98f951f0: gnome3.gnome-disk-utility: 3.38.1 -> 3.38.2
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-disk-utility/3.38/gnome-disk-utility-3.38.2.news)
	3.38.2 - February 11, 2020
	==========================

	Kai Lüke:
	 * Ignore the --xid option when formatting from Nautilus
	   (this aligns the behavior under X11 with that on Wayland)

	Updated translations:
	 * Kjartan Maraas (nb), Źmicier Turok (be)

588505d1d0bd1fe335222cc17b5fd524398375aa: gnome3.gnome-desktop: 3.38.2 -> 3.38.4
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-desktop/3.38/gnome-desktop-3.38.3.news)
	==============
	Version 3.38.3
	==============

	Translation updates

	(https://ftp.gnome.org/pub/GNOME/sources/gnome-desktop/3.38/gnome-desktop-3.38.4.news)
	==============
	Version 3.38.4
	==============

	Translation updates

50d6fae3da6200c5b2d9377a6ff005f413163bb4: gnome3.gnome-control-center: 3.38.1 -> 3.38.4
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-control-center/3.38/gnome-control-center-3.38.2.news)
	================
	Version 3.38.2
	================

	- Updated translations

	Applications:
	- Fix NULL hash table being unreffed.

	Keyboard:
	- fix gtk_widget_get_can_default assertion error.

	Network:
	- Correctly detect when ethernet devices are hotplugged.

	Printers:
	- Make printers panel have a smaller minimum width.
	- Fix leak of printer name in callbacks.

	Sharing:
	- Disable Tracker 3.

	Sound:
	- Update libgvc to add support for recent UCM related changes in ALSA and
	  PulseAudio.

	Users:
	- Fix free of const string.

	Wacom:
	- Fix a critical warning if loading a cursor fails.

	(https://ftp.gnome.org/pub/GNOME/sources/gnome-control-center/3.38/gnome-control-center-3.38.3.news)
	================
	Version 3.38.3
	================

	- Updated translations

	Display:
	- Fix crash when unable to get display configuration.

	Network:
	- Fix smal leak getting WiFi secrets.

	Printers:
	- Fix small leaks in new printer dialog.

	User Accounts:
	- Fix crash showing error in fingerprint dialog.

	(https://ftp.gnome.org/pub/GNOME/sources/gnome-control-center/3.38/gnome-control-center-3.38.4.news)
	================
	Version 3.38.4
	================

	- Updated translations

	User Accounts:
	- Properly handle claiming errors if we're already claiming.
	- Always call EnrollStop on enrollment complete.

16845e9e237458b3fe05da872c91b977032ce40f: vte: 0.62.1 -> 0.62.2
	No file describing changes found for group in cluster with “0.62.2”
09aaf505361f44c9acb2e08fe887d25ce71584ca: glibmm: 2.64.2 -> 2.64.5
	(https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.64/glibmm-2.64.4.news)
	2.64.4: (stable):

	The tarball for 2.64.4 has been created with 'meson dist'.
	If you build with Autotools from the tarball, please read the relevant
	part of the README file.

	Glib:
	* PropertyProxyConnectionNode::connect_changed():
	  Fix using without property name
	  (Daniel Boles) Issue #74 <https://gitlab.gnome.org/GNOME/glibmm/issues/74> (wswfc), merge request !35 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/35>

	gmmproc:
	* Add optional decl_prefix parameter to _WRAP_GERROR and _WRAP_ENUM
	  Used for adding GLIBMM_API or similar for MS Visual C++
	  (Chun-wei Fan) Merge request !31 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/31>
	* Allow decorating comparison operators (for Visual Studio builds)
	  (Chun-wei Fan) Merge request !34 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/34>
	* _CLASS_BOXEDTYPE, _CLASS_OPAQUE_COPYABLE: Fix move assignment
	  (Kjell Ahlstedt) Issue #76 <https://gitlab.gnome.org/GNOME/glibmm/issues/76> (misos1)
	* Decorate private generated classes with __declspec when building
	  with Visual Studio
	  (Chun-wei Fan) Merge request !40 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/40>, !42 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/42>
	* generate_wrap_init.pl.in: Use g_type_ensure(SomeClass::get_type())
	  to ensure that get_type() is called
	  (Kjell Ahlstedt)

	Build:
	* Use __declspec(dllexport) consistently when building glibmm with
	  Visual Studio
	  (Chun-wei Fan) Merge request !31 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/31>
	* Meson build: Set default value of the 'warnings' option to 'min'
	  (Kjell Ahlstedt)
	* Improve NMake support
	  (Chun-wei Fan)
	* Improve Visual Studio support
	  (Chun-wei Fan) Merge request !36 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/36>
	* docs/reference/: Update for Doxygen >= 1.8.16
	  (Kjell Ahlstedt)
	* Meson build: Fix versioning on macOS
	  (Kjell Ahlstedt) Pull request libsigcplusplus#65 (Tom Schoonjans)

	Documentation:
	* Glib::BalancedTree docs: Recommend std::map or std::unordered_map
	  (Kjell Ahlstedt)
	* Meson build: Add missing Glib::Value and Variant documentation
	  (Kjell Ahlstedt)

	(https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.64/glibmm-2.64.5.news)
	2.64.5: (stable):

	The tarball for 2.64.5 has been created with 'meson dist'.
	If you build with Autotools from the tarball, please read the relevant
	part of the README file.

	gmmproc:
	* Fix compatibility with gtkmm 3.24.2
	  (Kjell Ahlstedt) Issue #82 <https://gitlab.gnome.org/GNOME/glibmm/issues/82> (Michael Catanzaro)

	Build:
	* Meson build: Fix Cocoa (macOS) detection
	  (Tom Schoonjans) Merge request !43 <https://gitlab.gnome.org/GNOME/glibmm/merge_requests/43>

2f17a4cd40cd2b122e533d70e153f891837dfc99: gnome3.eog: 3.38.1 -> 3.38.2
	(https://ftp.gnome.org/pub/GNOME/sources/eog/3.38/eog-3.38.2.news)
	Version 3.38.2
	--------------

	Bug fixes:

	 #169 <https://gitlab.gnome.org/GNOME/eog/issues/169>, Warning about overwriting GError when unlinking a directory
	       while viewing (Felix Riemann)
	 #172 <https://gitlab.gnome.org/GNOME/eog/issues/172>, Update appdata screenshot (Evi Kavrochorianou)

	New and updated translations:

	- Kjartan Maraas [nb]

	New and updated manual translations

	- Miquel-Àngel Burgos i Fradeja [ca]

64ecd414fdeabe3949b7574b5c68fcd3f520c0e0: gnome3.dconf-editor: 3.38.0 -> 3.38.2, cleanup
	Unable to recognize updated package.
