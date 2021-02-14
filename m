From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/workflows/labels.yml: label PRs
Date: Sun, 14 Feb 2021 03:36:22 +0000
Message-ID: <113077.patch.2ec40a83807f@nixpkgs.nixlore.dev>
In-Reply-To: <113077@nixpkgs.nixlore.dev>
References: <113077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077/commits/2ec40a83807f923ea49b7cc51330149f263b76c1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml          | 149 +++++++++++++++++++++++++++++++++++
 .github/workflows/labels.yml |  14 ++++
 2 files changed, 163 insertions(+)
 create mode 100644 .github/labeler.yml
 create mode 100644 .github/workflows/labels.yml

diff --git a/.github/labeler.yml b/.github/labeler.yml
new file mode 100644
index 000000000000..7bb2552cf7ac
--- /dev/null
+++ b/.github/labeler.yml
@@ -0,0 +1,149 @@
+"6.topic: agda":
+  - doc/languages-frameworks/agda.section.md
+  - nixos/tests/agda.nix
+  - pkgs/build-support/agda/**/*
+  - pkgs/development/libraries/agda/**/*
+  - pkgs/top-level/agda-packages.nix
+
+"6.topic: emacs":
+  - nixos/modules/services/editors/emacs.nix
+  - nixos/modules/services/editors/emacs.xml
+  - nixos/tests/emacs-daemon.nix
+  - pkgs/applications/editors/emacs-modes/**/*
+  - pkgs/applications/editors/emacs/**/*
+  - pkgs/build-support/emacs/**/*
+  - pkgs/top-level/emacs-packages.nix
+
+"6.topic: erlang":
+  - doc/languages-frameworks/beam.xml
+  - pkgs/development/beam-modules/**/*
+  - pkgs/development/interpreters/elixir/**/*
+  - pkgs/development/interpreters/erlang/**/*
+  - pkgs/development/tools/build-managers/rebar/**/*
+  - pkgs/development/tools/build-managers/rebar3/**/*
+  - pkgs/development/tools/erlang/**/*
+  - pkgs/development/tools/elixir/**/*
+  - pkgs/top-level/beam-packages.nix
+
+"6.topic: fetch":
+  - pkgs/build-support/fetch/**/*
+
+"6.topic: GNOME":
+  - pkgs/desktops/gnome-3/**/*
+  - nixos/modules/services/x11/desktop-managers/gnome3.nix
+  - nixos/tests/gnome3.nix
+  - nixos/tests/gnome3-xorg.nix
+  - nixos/modules/services/desktops/gnome3/**/*
+  - doc/languages-frameworks/gnome.xml
+
+"6.topic: golang":
+  - pkgs/development/compilers/go/**/*
+  - pkgs/development/go-modules/**/*
+  - doc/languages-frameworks/go.xml
+
+"6.topic: haskell":
+  - pkgs/development/compilers/ghc/**/*
+  - pkgs/development/tools/haskell/**/*
+  - pkgs/development/haskell-modules/**/*
+  - pkgs/top-level/haskell-packages.nix
+  - doc/languages-frameworks/haskell.md
+
+"6.topic: kernel":
+  - pkgs/build-support/linux/kernel/**/*
+
+"6.topic: lua":
+  - pkgs/development/lua-modules/**/*
+  - pkgs/top-level/lua-packages.nix
+  - pkgs/development/interpreters/lua-5/**/*
+  - pkgs/development/interpreters/luajit/**/*
+
+"6.topic: nixos":
+  - nixos/**/*
+
+"6.topic: ocaml":
+  - doc/languages-frameworks/ocaml.section.md
+  - pkgs/top-level/ocaml-packages.nix
+  - pkgs/development/ocaml-modules/**/*
+  - pkgs/development/compilers/ocaml/**/*
+  - pkgs/development/tools/ocaml/**/*
+  - pkgs/development/compilers/reason/**/*
+
+"6.topic: pantheon":
+  - pkgs/desktops/pantheon/**/*
+  - nixos/tests/pantheon.nix
+  - nixos/modules/services/x11/desktop-managers/pantheon.nix
+  - nixos/modules/services/x11/display-managers/lightdm-greeters/pantheon.nix
+  - nixos/modules/services/desktops/pantheon/**/*
+
+"6.topic: policy discussion":
+  - .github/**/*
+
+"6.topic: printing":
+  - pkgs/misc/cups/**/*
+  - nixos/modules/services/printing/cupsd.nix
+
+"6.topic: python":
+  - pkgs/top-level/python-packages.nix
+  - pkgs/development/interpreters/python/**/*
+  - pkgs/development/python-modules/**/*
+  - doc/languages-frameworks/python.md
+
+"6.topic: qt/kde":
+  - pkgs/applications/kde/**/*
+  - pkgs/desktops/plasma-5/**/*
+  - pkgs/development/libraries/kde-frameworks/**/*
+  - pkgs/development/libraries/qt-5/**/*
+  - doc/languages-frameworks/qt.xml
+  - nixos/modules/services/x11/desktop-managers/plasma5.nix
+  - nixos/tests/plasma5.nix
+
+"6.topic: ruby":
+  - pkgs/development/interpreters/ruby/**/*
+  - pkgs/development/ruby-modules/**/*
+  - doc/languages-frameworks/ruby.xml
+
+"6.topic: rust":
+  - pkgs/development/compilers/rust/**/*
+  - pkgs/build-support/rust/**/*
+  - doc/languages-frameworks/rust.md
+
+"6.topic: stdenv":
+  - pkgs/stdenv/**/*
+
+"6.topic: steam":
+  - pkgs/games/steam/**/*
+
+"6.topic: systemd":
+  - pkgs/os-specific/linux/systemd/**/*
+  - nixos/modules/system/boot/systemd/**/*
+
+"6.topic: TeX":
+  - pkgs/tools/typesetting/tex/**/*
+  - doc/languages-frameworks/texlive.xml
+
+"6.topic: vim":
+  - pkgs/applications/editors/vim/**/*
+  - pkgs/misc/vim-plugins/**/*
+  - doc/languages-frameworks/vim.md
+
+"6.topic: xfce":
+  - pkgs/desktops/xfce/**/*
+  - pkgs/destkops/xfce4-14/**/*
+  - nixos/doc/manual/configuration/xfce.xml
+  - nixos/modules/services/x11/desktop-managers/xfce4-14.nix
+  - nixos/modules/services/x11/desktop-managers/xfce.nix
+  - nixos/tests/xfce.nix
+  - nixos/tests/xfce4-14.nix
+
+"6.topic: cinnamon":
+  - pkgs/desktops/cinnamon/**/*
+
+"8.has: changelog":
+  - doc/manual/release-notes/**/*
+
+"8.has: documentation":
+  - doc/**/*
+  - nixos/doc/**/*
+
+"8.has: module (update)":
+  - nixos/modules/**/*
diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
new file mode 100644
index 000000000000..1139807753db
--- /dev/null
+++ b/.github/workflows/labels.yml
@@ -0,0 +1,14 @@
+name: "Label PR"
+
+on:
+  pull_request_target:
+
+jobs:
+  labels:
+    runs-on: ubuntu-latest
+    if: github.repository_owner == 'NixOS'
+    steps:
+    - uses: actions/labeler@v3
+      with:
+        repo-token: ${{ secrets.GITHUB_TOKEN }}
+        sync-labels: true
