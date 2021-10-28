From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gajim: 1.3.2 -> 1.3.3
Date: Thu, 28 Oct 2021 14:46:45 +0000
Message-ID: <143041.c953919209@nixpkgs.nixlore.dev>
In-Reply-To: <143041@nixpkgs.nixlore.dev>
References: <143041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143041#issuecomment-953919209
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, so it looks like there is a test failure?

nope on my computer the successfully runs:
```
Successfully installed gajim-1.3.3
/build/gajim-gajim-1.3.3
Finished executing pipInstallPhase
giDiscoverSelf
glibPreFixupPhase
giDiscoverSelf
gappsWrapperArgsHook
dropIconThemeCache
post-installation fixup
Symlinking parent icon themes...
shrinking RPATHs of ELF executables and libraries in /nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3
gzipping man pages under /nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3/share/man/
strip is /nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3/lib  /nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3/bin
patching script interpreter paths in /nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3
checking for references to /build/ in /nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3...
Rewriting #!/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9 to #!/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6
wrapping `/nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3/bin/gajim-history-manager'...
Rewriting #!/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9 to #!/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6
wrapping `/nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3/bin/gajim'...
Rewriting #!/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9 to #!/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6
wrapping `/nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3/bin/gajim-remote'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing gajim.egg-info/PKG-INFO
writing dependency_links to gajim.egg-info/dependency_links.txt
writing entry points to gajim.egg-info/entry_points.txt
writing requirements to gajim.egg-info/requires.txt
writing top-level names to gajim.egg-info/top_level.txt
reading manifest file 'gajim.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*.pyc' found under directory '*'
adding license file 'COPYING'
adding license file 'AUTHORS'
writing manifest file 'gajim.egg-info/SOURCES.txt'
running build_ext
/build/gajim-gajim-1.3.3/gajim/common/app.py:41: PyGIWarning: Gdk was imported without specifying a version first. Use gi.require_version('Gdk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gdk
No translations found
Dirs searched: [PosixPath('/homeless-shelter/.local/share'), PosixPath('/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/share'), PosixPath('/nix/store/s8cpdzxirb9yxqzax04wybprysb29gcg-gettext-0.21/share'), PosixPath('/nix/store/yqszmcnba775z8rd8mwsyjdjb8fvi8cn-gtk+3-3.24.30/share'), PosixPath('/nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0/share'), PosixPath('/nix/store/5kp9rhdnmf40aqy6rf844rfyfy5qj7c4-dbus-1.12.20/share'), PosixPath('/nix/store/fj3ywsx22xvjd4mly4323ikjcavyv91v-patchelf-0.13/share'), PosixPath('/nix/store/9jm79rjl0shlj7lrjn8k6dlvsm8j8r87-gobject-introspection-1.70.0-dev/share'), PosixPath('/nix/store/9xii3hdg3jgb8856k7rh9d3hx8bvdyz1-gtk+3-3.24.30-dev/share'), PosixPath('/nix/store/kz2m4j0xy2gj20s334dv7ibi7lpkgvbf-atk-2.36.0-dev/share'), PosixPath('/nix/store/2zfq03x4zzpl109l8d0a1lhimk3r0jw7-gdk-pixbuf-2.42.6-dev/share'), PosixPath('/nix/store/43nphj0pvw1zyda5f3zxqlrbjnxs6zqr-gsettings-desktop-schemas-41.0/share'), PosixPath('/nix/store/6wb4hv6ckpjx37sdrl4hk9n3za0pf6x7-pango-1.48.10-dev/share'), PosixPath('/nix/store/jk43j1chppmhvkwyhf4z6m2agnqdc0qx-harfbuzz-2.8.2-dev/share'), PosixPath('/nix/store/bpflb6w6l1x2cgjv2dxnc3i3jrd6qh60-farstream-0.2.8-dev/share'), PosixPath('/nix/store/ia13i1iw65q7qfq99kmn80rzr0an7ka6-gstreamer-1.18.4-dev/share'), PosixPath('/nix/store/kxmhzmnff9drmkrda39rh20qr8ancyan-gst-plugins-base-1.18.4-dev/share'), PosixPath('/nix/store/n22y3ml8qpp4rwaqlbjjimf3gpl6cnp6-gst-plugins-bad-1.18.2-dev/share'), PosixPath('/nix/store/wsc3g746ka8q2bpsr3cqyiz3rdnqypjx-libnice-0.1.18-dev/share'), PosixPath('/nix/store/djlh8ybqdm1q35x0x2bhp2vqhm46ig82-libsecret-0.20.4-dev/share'), PosixPath('/nix/store/48prw8dd12wra8mkf80xzphd13cb1qp6-gspell-1.9.1-dev/share'), PosixPath('/nix/store/4ybjqz2zhxql7s4s0zzcgl6a2hpqqniv-gupnp-igd-1.2.0-dev/share'), PosixPath('/nix/store/gbvb0x45bvxiwwg2vwdpm512z701j65n-gupnp-1.2.4-dev/share'), PosixPath('/nix/store/p47hqynxsqfs40dx81d8kna65ijc0awv-gssdp-1.2.3-dev/share'), PosixPath('/nix/store/8r7gpn609yi0aiiiknpjqz53k0v5brc7-libsoup-2.74.0-dev/share'), PosixPath('/nix/store/08dgsww290m69qrmsi4z0111nxxvjw5p-libappindicator-gtk3-12.10.1+20.10.20200706.1-dev/share'), PosixPath('/nix/store/ddmclagq0wcqmc6vxwyxjqq135higr1c-libdbusmenu-gtk3-16.04.0/share')]

(setup.py:1432): dbind-WARNING **: 14:43:44.457: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
/build/gajim-gajim-1.3.3/gajim/application.py:45: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk
Logger gajim level set to 50
Logger nbxmpp level set to 50
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
/build/gajim-gajim-1.3.3/gajim/gtk/gstreamer.py:16: PyGIWarning: Gst was imported without specifying a version first. Use gi.require_version('Gst', '1.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gst
/build/gajim-gajim-1.3.3/gajim/common/jingle_transport.py:415: PyGIWarning: Farstream was imported without specifying a version first. Use gi.require_version('Farstream', '0.2') before import to ensure that the right version gets loaded.
  from gi.repository import Farstream
test_instantiation (test.unit.test_gui_interface.TestInterface)
Test that we can proper initialize and do not fail on globals ... Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
creating /build/gajim/certs directory
creating /build/gajim/cert_store directory
creating /build/gajim/debug directory
creating /build/gajim/plugins_data directory
creating /build/gajim/localcerts directory
creating /build/gajim/plugins_download directory
creating /build/gajim/plugins directory
creating /build/gajim/avatars directory
creating /build/gajim/bob directory
/build/gajim-gajim-1.3.3/gajim/gtk/statusicon.py:145: DeprecationWarning: Gtk.StatusIcon.set_visible is deprecated
  self.status_icon.set_visible(True)
/build/gajim-gajim-1.3.3/gajim/gtk/statusicon.py:157: DeprecationWarning: Gtk.StatusIcon.set_from_icon_name is deprecated
  self.status_icon.set_from_icon_name(icon_name)
ok
test_links_regexp_entire (test.no_gui.test_regex.Test) ... ok
test_generate_suggestions (test.no_gui.unit.test_nick_completion.Test) ... ok

----------------------------------------------------------------------
Ran 3 tests in 0.855s

OK
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
/nix/store/id4idiiqlkdyf8bap6dx5wm5agk4bqbc-gajim-1.3.3
```

could you send me your logs (or a link to an CI with logs) if i am wrong on other systems without gui.
so maybe we still need to remove `test/unit/test_gui_interface.py`.
