From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] vscode-extensions.vadimcn.vscode-lldb: rename directory
Date: Sat, 18 Mar 2023 17:16:54 +0000
Message-ID: <221878.patch.2fb2e7f05536@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/2fb2e7f05536af20e26cfb092b4a1a71561533ec
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |    2 +-
 .../build-deps/default.nix                    |   17 +
 .../build-deps/node-env.nix                   |  598 +++
 .../build-deps/node-packages.nix              | 3201 +++++++++++++++++
 .../cmake-build-extension-only.patch          |   52 +
 .../vadimcn.vscode-lldb/default.nix           |  113 +
 .../fix-python-installation.patch             |   13 +
 .../extensions/vadimcn.vscode-lldb/lldb.nix   |   35 +
 .../extensions/vadimcn.vscode-lldb/update.sh  |   45 +
 .../vscode-lldb/build-deps/default.nix        |   17 -
 .../vscode-lldb/build-deps/node-env.nix       |  598 ---
 .../vscode-lldb/build-deps/node-packages.nix  | 3201 -----------------
 .../cmake-build-extension-only.patch          |   52 -
 .../vscode/extensions/vscode-lldb/default.nix |  113 -
 .../vscode-lldb/fix-python-installation.patch |   13 -
 .../vscode/extensions/vscode-lldb/lldb.nix    |   35 -
 .../vscode/extensions/vscode-lldb/update.sh   |   45 -
 17 files changed, 4075 insertions(+), 4075 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/node-env.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/node-packages.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/cmake-build-extension-only.patch
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/fix-python-installation.patch
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix
 create mode 100755 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/node-env.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/node-packages.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/cmake-build-extension-only.patch
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/fix-python-installation.patch
 delete mode 100644 pkgs/applications/editors/vscode/extensions/vscode-lldb/lldb.nix
 delete mode 100755 pkgs/applications/editors/vscode/extensions/vscode-lldb/update.sh

[nixlore: this patch is 321840 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/node-env.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/node-env.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/node-packages.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/build-deps/node-packages.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/cmake-build-extension-only.patch b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/cmake-build-extension-only.patch
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/fix-python-installation.patch b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/fix-python-installation.patch
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/default.nix b/pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/node-env.nix b/pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/node-env.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/node-packages.nix b/pkgs/applications/editors/vscode/extensions/vscode-lldb/build-deps/node-packages.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/cmake-build-extension-only.patch b/pkgs/applications/editors/vscode/extensions/vscode-lldb/cmake-build-extension-only.patch
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vscode-lldb/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/fix-python-installation.patch b/pkgs/applications/editors/vscode/extensions/vscode-lldb/fix-python-installation.patch
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/lldb.nix b/pkgs/applications/editors/vscode/extensions/vscode-lldb/lldb.nix
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/update.sh b/pkgs/applications/editors/vscode/extensions/vscode-lldb/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/2fb2e7f05536af20e26cfb092b4a1a71561533ec.patch
