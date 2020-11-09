From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: 1.2.0 -> 1.2.1
Date: Mon, 09 Nov 2020 22:42:33 +0000
Message-ID: <102545.c724322341@nixpkgs.nixlore.dev>
In-Reply-To: <102545@nixpkgs.nixlore.dev>
References: <102545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102545#issuecomment-724322341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102545` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  33 packages marked as broken and skipped:

- almanah
- atom
- atom-beta
- devede
- gnome-recipes
- gnome3.nautilus-python
- jellyfin-mpv-shim
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- liquidsoap
- pympress
- python27Packages.pyglet
- python27Packages.python-vlc
- python27Packages.pytmx
- python37Packages.baselines
- python37Packages.gym
- python37Packages.pyglet
- python37Packages.python-vlc
- python37Packages.pytmx
- python37Packages.rl-coach
- python37Packages.roboschool
- python38Packages.gym
- python38Packages.pyglet
- python38Packages.python-vlc
- python38Packages.pytmx
- python38Packages.roboschool
- sublime-music

  23 packages failed to build:

- anki
- curseradio
- ffmpeg-full
- frostwire
- handbrake
- haskellPackages.mplayer-spot
- hydron
- libbluray
- manim
- mnemosyne
- mpc-qt
- mplayer
- mpv-unwrapped
- olive-editor
- plex-mpv-shim
- python27Packages.pydub
- python37Packages.mpv
- python37Packages.pydub
- python38Packages.mpv
- python38Packages.pydub
- somafm-cli
- tuijam
- vcs

probably some false positives here except maybe:
```
streamz/tests/test_dask.py:168
/private/tmp/nix-build-python3.7-streamz-0.5.5.drv-0/streamz-0.5.5/streamz/tests/test_dask.py:168:
PytestUnknownMarkWarning: Unknown pytest.mark.slow - is this a typo?  You can register custom marks to avoid
this warning - for details, see https://docs.pytest.org/en/latest/mark.html
@pytest.mark.slow
-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
ERROR streamz/dataframe/tests/test_dataframes.py - TypeError: unsupported ope...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 2 deselected, 6 warnings, 1 error in 3.59s ==================
builder for '/nix/store/za5afjnz7j7zbcsyhgq4k2pxsym450ib-python3.8-streamz-0.5.5.drv' failed with exit code 2;
last 10 log lines:
streamz/tests/test_dask.py:168
/private/tmp/nix-build-python3.8-streamz-0.5.5.drv-0/streamz-0.5.5/streamz/tests/test_dask.py:168:
PytestUnknownMarkWarning: Unknown pytest.mark.slow - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/latest/mark.html
@pytest.mark.slow
-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
ERROR streamz/dataframe/tests/test_dataframes.py - TypeError: unsupported ope...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 2 deselected, 6 warnings, 1 error in 3.10s ==================
builder for '/nix/store/yx4gdbaf6v5y6hjdxbqcjg91bbvcf7sr-vector-0.10.0.drv' failed with exit code 101; last 10 log lines:
sinks::util::http::test::util_http_it_makes_http_requests
topology::config::watcher::tests::file_update
topology::config::watcher::tests::sym_file_update
types::tests::parse_timestamp_auto
types::tests::timestamp_conversion
types::tests::timestamp_param_conversion
test result: FAILED. 144 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out
error: test failed, to rerun pass '--lib'
cannot build derivation '/nix/store/h481gki4f92s33hfl9qy2hj1rzk5ik9x-env.drv': 3 dependencies couldn't be built
```
