From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove orphaned packages
Date: Wed, 20 Jan 2021 15:03:20 +0000
Message-ID: <110179.patch.8ecf10bbce02@nixpkgs.nixlore.dev>
In-Reply-To: <110179@nixpkgs.nixlore.dev>
References: <110179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110179/commits/8ecf10bbce026b7cb111cee2ba3de710e12a4051
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |     1 -
 nixos/modules/services/web-apps/trilium.nix   |   137 -
 nixos/tests/all-tests.nix                     |     1 -
 nixos/tests/zsh-history.nix                   |    35 -
 .../networking/cluster/spacegun/default.nix   |    27 -
 .../cluster/spacegun/generate-dependencies.sh |    10 -
 .../cluster/spacegun/node-composition.nix     |    17 -
 .../cluster/spacegun/node-packages.nix        | 11477 ----------------
 .../networking/cluster/spacegun/package.json  |     3 -
 .../matrix-appservice-slack/default.nix       |    25 -
 .../generate-dependencies.sh                  |    11 -
 .../node-composition.nix                      |    17 -
 .../matrix-appservice-slack/node-packages.nix |  3912 ------
 .../matrix-appservice-slack/package.json      |     3 -
 pkgs/tools/networking/gandi-cli/default.nix   |    38 -
 pkgs/top-level/aliases.nix                    |     3 +
 pkgs/top-level/all-packages.nix               |     6 -
 17 files changed, 3 insertions(+), 15720 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/trilium.nix
 delete mode 100644 nixos/tests/zsh-history.nix
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/node-composition.nix
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/node-packages.nix
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/package.json
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
 delete mode 100644 pkgs/tools/networking/gandi-cli/default.nix

[nixlore: this patch is 601569 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/zsh-history.nix b/nixos/tests/zsh-history.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/package.json b/pkgs/applications/networking/cluster/spacegun/package.json
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json b/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
diff --git a/pkgs/tools/networking/gandi-cli/default.nix b/pkgs/tools/networking/gandi-cli/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8ecf10bbce026b7cb111cee2ba3de710e12a4051.patch
