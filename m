From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Sun, 14 Mar 2021 03:11:28 +0000
Message-ID: <116050.c798824905@nixpkgs.nixlore.dev>
In-Reply-To: <116050@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#issuecomment-798824905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those remaining changelogs look okay too:

bf7f6226705f74d4ef0bb8ad23be788fb463cfec: tracker-miners: 3.0.1 -> 3.0.4
	(https://ftp.gnome.org/pub/GNOME/sources/tracker-miners/3.0/tracker-miners-3.0.3.news)
	NEW in 3.0.3 - 2020-12-09
	=========================
	  * Allow newstatat/statat64 syscalls
	  * Brown paper bag release

	NEW in 3.0.2 - 2020-12-08
	=========================
	  * Fix sched test under non glibc platforms
	  * Refcount fixes
	  * Avoid the fluiddec gstreamer plugin
	  * Ensure to avoid non-native files in tracker-extract-3
	  * CI fixes

	Translations: pt

	(https://ftp.gnome.org/pub/GNOME/sources/tracker-miners/3.0/tracker-miners-3.0.4.news)
	NEW in 3.0.4 - 2021-01-10
	=========================
	  * Improve time_t interpretation for negative timestamps
	  * Fix "tracker3 search --folders"
	  * Fix crasher after tracker-miner-fs SPARQL failures
	  * CI fixes

	Translations: ro

93221ceffce9a64efa4a36291f3ed70399575a2e: tracker: 3.0.1 -> 3.0.3
	(https://ftp.gnome.org/pub/GNOME/sources/tracker/3.0/tracker-3.0.2.news)
	NEW in 3.0.2 - 2020-12-08
	=========================
	  * Update some wording in website
	  * Fix initialization issues in portal
	  * Improve turtle parser
	  * Improve checks for dates in the far past/future
	  * Cleanup meson build options
	  * Fix invalid reads
	  * Make UPDATE parser tree processing iterative rather
	    than recursive
	  * Fix errors in tracker:uri-is-parent
	  * Protect harder against invalid database state
	  * Introspection annotation fixes
	  * Improve thread safety of internal ontology objects
	  * Add missing <package> element to gir file

	(https://ftp.gnome.org/pub/GNOME/sources/tracker/3.0/tracker-3.0.3.news)
	NEW in 3.0.3 - 2021-01-10
	=========================
	  * Avoid FTS5 table inconsistency with SQLite >= 3.34.0
	  * Fix out parameter in VAPI/Vala files

	Translations: ro

4e94d2d04ac94f4776b74977e1b69f1738c4f025: gtkmm3: 3.24.2 -> 3.24.3
	(https://ftp.gnome.org/pub/GNOME/sources/gtkmm/3.24/gtkmm-3.24.3.news)
	3.24.3 (stable):

	The tarball for 3.24.3 has been created with 'meson dist'.
	If you build with Autotools from the tarball, please read the relevant
	part of the README file.

	Gtk:
	* Actionable::get_action_target_value(): Fix ref count
	  (Kjell Ahlstedt)

	Documentation:
	* Improve the documentation of Gtk::Application::add_window()
	  and Gtk::Window::set_application()
	  (Kjell Ahlstedt) Issue #56 <https://gitlab.gnome.org/GNOME/gtkmm/issues/56> (Daniel Boles)
	* Gtk::Button::set_image(): Fix the documentation
	  (Daniel Boles) Issue #58 <https://gitlab.gnome.org/GNOME/gtkmm/issues/58>, merge request !22 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/22>
	* Gtk::TreeView::append_column(): Add code example
	  (Pavlo Solntsev) Merge request !21 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/21>
	* README: Add instructions for building gtkmm
	  (Kjell Ahlstedt)
	* Explain key values
	  (Kjell Ahlstedt) Issue #6 <https://gitlab.gnome.org/GNOME/gtkmm/issues/6> (Mark Vender)

	Demos:
	* Don't use C++14 auto deduction
	  (Daniel Boles)
	* Update the GLArea demo (similar to updates in gtk+)
	  (Kjell Ahlstedt)
	* GLArea demo: Fix a crash
	  (Kjell Ahlstedt) Issue #63 <https://gitlab.gnome.org/GNOME/gtkmm/issues/63> (Gerlof Fokkema)

	Tests:
	* Builder test: Test derived props declared in C++
	  (Daniel Boles) Merge request !23 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/23>

	Build:
	* Improve NMake support
	  (Chun-wei Fan)
	* Fix Autotools build with X11 backend disabled (--enable-x11-backend=no)
	  (Kjell Ahlstedt)
	* Use __declspec(dllexport) when building with Visual Studio
	  (Chun-wei Fan) Merge request !25 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/25>
	* Add support for building gtkmm with Meson
	  (Chun-wei Fan, Kjell Ahlstedt) Merge request !24 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/24>, !26 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/26>
	* docs/reference/: Update for Doxygen >= 1.8.16
	  (Kjell Ahlstedt)
