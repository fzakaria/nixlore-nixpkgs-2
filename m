From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: 0.9.25 -> 0.9.28
Date: Sat, 20 Mar 2021 10:30:41 +0000
Message-ID: <117016.c803287119@nixpkgs.nixlore.dev>
In-Reply-To: <117016@nixpkgs.nixlore.dev>
References: <117016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117016#issuecomment-803287119
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117016` at fb542cd9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  62 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.baloo
- libsForQt512.baloo-widgets
- libsForQt512.discover
- libsForQt512.dolphin
- libsForQt512.dolphin-plugins
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.gwenview
- ...

  3 packages failed to build (new failures):

- gnome3.sushi <https://gist.github.com/d1d8a9fb40f3e21a7076ccd38f4a28c9>
- pantheon.appcenter <https://gist.github.com/f0072d49069332f3819348c30c2aeba8>
- setzer <https://gist.github.com/00e21756e355a3c5c8853941c140b797>

  46 packages skipped due to time constraints:

- caffe
- denemo
- dero
- gerbil
- gerbil-unstable
- glom
- kdev-php
- kdev-python
- kdevelop-unwrapped
- knot-dns
- ...

  41 packages built successfully:

- appstream <https://gist.github.com/8a6f253bc1fe73c43c76e78cc92c4c14>
- bookworm <https://gist.github.com/34117b4bf4ae108f36dc3183d5e4ba24>
- evince <https://gist.github.com/fc55198540efdf373abba436f0d3e9b7> (gnome3.evince)
- feeds <https://gist.github.com/85dda5deef811c3a8d80630b602bdc2f>
- gawkextlib.lmdb <https://gist.github.com/1eefe82c3efb6da9ead79b0eed3ff5e5>
- grab-site <https://gist.github.com/a2042606246cbaacd904019a34df8a7c>
- haskellPackages.lmdb <https://gist.github.com/395e6239af09011b04927d021e4c8b45>
- haskellPackages.lmdb-high-level <https://gist.github.com/35e0865af82a0b672ef431cc607f764f>
- haskellPackages.lmdb-simple <https://gist.github.com/d6adefa28f332a5941b59089de749872>
- libsForQt5.appstream-qt <https://gist.github.com/da5ae8ff3a3bca9d377372ca3deda695> (libsForQt515.appstream-qt ,plasma5Packages.appstream-qt)
- libsForQt5.baloo <https://gist.github.com/dae23d65e7b02ceb1a541be768a35d43> (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets <https://gist.github.com/760c5a0ebcacb63600d9724606eac10f> (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.dragon <https://gist.github.com/748c6e890a80b19ce786078836f86747> (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kde-cli-tools <https://gist.github.com/c69558d08cd5967616a454732aa41ed1> (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys <https://gist.github.com/5bd2c8b37f8f3b4920b5468721324466> (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmenuedit <https://gist.github.com/99517c75a032ee02e0dc086a524ded96> (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite <https://gist.github.com/42ce9ac802a2599a2b34a68246eb4898> (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces <https://gist.github.com/2858e36a3202a9a2dc98dfdf6588c402> (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling <https://gist.github.com/bef32623bc6e5713d4561660e2fa8e1e> (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute <https://gist.github.com/c62fc21be4b31d200c6ee3e2b04982c3> (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-browser-integration <https://gist.github.com/78b147ba572dc8f82782c3089a34e497> (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks <https://gist.github.com/3424770c619f1ec5b06b61f590cbb9c1> (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace <https://gist.github.com/220c48edf0b02bbe0d6447f97aefd3ff> (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings <https://gist.github.com/faf00c3146633a07fab0f0f7b6de6a66> (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt512.appstream-qt <https://gist.github.com/fa984c7f2c4bde6b8bca08dae5e2ed81>
- libsForQt514.appstream-qt <https://gist.github.com/f1674c6fb3b65044961c4246e2ad508f>
- libsForQt514.baloo <https://gist.github.com/16d6e24e8cf20e9f17f73469a8c964af>
- libsForQt514.baloo-widgets <https://gist.github.com/adad5bd233e5b166f0e553ab2e33a9e8>
- libsForQt514.dragon <https://gist.github.com/a10ea9683fde1ed179d3d823d43b2cc1>
- lmdb <https://gist.github.com/429426cba0568542f021fcc4d9016554>
- metadata-cleaner <https://gist.github.com/d3e6a36d883a502f242d980a0e410bd7>
- meteo <https://gist.github.com/3364f498d4b4d03e077b27ad640bd426>
- pantheon.elementary-calculator <https://gist.github.com/a89d902174ae2082a0fe82f7efcf12da>
- pantheon.elementary-camera <https://gist.github.com/7d8ba84b573161b8e5e46bcaf667822d>
- pantheon.elementary-code <https://gist.github.com/d31767aa3b34c81cd0527bc59ed99fbc>
- pantheon.elementary-greeter <https://gist.github.com/a7b380887fea5e6299c1c23a2c4f3f3d>
- pantheon.elementary-terminal <https://gist.github.com/a5db17ede24282e9a6a48bc54f7b9915>
- pantheon.wingpanel-applications-menu <https://gist.github.com/054418456cc387cb9b0f1c9d10f0a2fd>
- pantheon.wingpanel-with-indicators <https://gist.github.com/cfd42e449d132a54f54ee00508102fcd>
- pentobi <https://gist.github.com/e570ad27716ce1e62fab4e8a604ce171>
- snippetpixie <https://gist.github.com/d52a787336080fcbe57ed852abe260f2>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/lmdb/default.nix:15:15:
```
   |
15 |   patches = [ ./hardcoded-compiler.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/lmdb/default.nix:28:3:
```
   |
28 |   checkPhase = "make test";
   |   ^
```
