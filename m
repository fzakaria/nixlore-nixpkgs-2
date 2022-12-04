From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] matrix-appservice-irc: convert to buildNpmPackage
Date: Sun, 04 Dec 2022 12:52:52 +0000
Message-ID: <204472.patch.234d0d8de2d1@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472/commits/234d0d8de2d1fc6bb7dc3423d3464a16e3900aa6
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-appservice-irc/default.nix         |   50 +-
 .../generate-dependencies.sh                  |   11 -
 .../node-composition.nix                      |   17 -
 .../matrix-appservice-irc/node-packages.nix   | 6954 -----------------
 .../matrix-appservice-irc/package.json        |   73 -
 .../matrix-appservice-irc/src.json            |   11 -
 .../matrix-appservice-irc/update.sh           |   26 -
 7 files changed, 22 insertions(+), 7120 deletions(-)
 delete mode 100755 pkgs/servers/matrix-synapse/matrix-appservice-irc/generate-dependencies.sh
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-irc/node-composition.nix
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-irc/node-packages.nix
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-irc/package.json
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-irc/src.json
 delete mode 100755 pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh

[nixlore: this patch is 284057 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/generate-dependencies.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/node-packages.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/package.json b/pkgs/servers/matrix-synapse/matrix-appservice-irc/package.json
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/src.json b/pkgs/servers/matrix-synapse/matrix-appservice-irc/src.json
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/234d0d8de2d1fc6bb7dc3423d3464a16e3900aa6.patch
