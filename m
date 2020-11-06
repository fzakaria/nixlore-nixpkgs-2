From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-appservice-discord: 0.5.2 -> 1.0.0
Date: Fri, 06 Nov 2020 00:30:33 +0000
Message-ID: <102973.patch.9474df2285f8@nixpkgs.nixlore.dev>
In-Reply-To: <102973@nixpkgs.nixlore.dev>
References: <102973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102973/commits/9474df2285f83e720ad2fd3e979d4458b6f1922c
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now uses Yarn instead of NPM, so we now use yarn2nix instead of
node2nix.
---
 .../matrix-appservice-discord/default.nix     |   79 +-
 .../matrix-appservice-discord/generate.sh     |   27 +-
 .../node-composition.nix                      |   17 -
 .../node-packages.nix                         | 5251 -----------------
 .../matrix-appservice-discord/package.json    |   80 +-
 .../yarn-dependencies.nix                     | 4317 ++++++++++++++
 6 files changed, 4476 insertions(+), 5295 deletions(-)
 delete mode 100644 pkgs/servers/matrix-appservice-discord/node-composition.nix
 delete mode 100644 pkgs/servers/matrix-appservice-discord/node-packages.nix
 create mode 100644 pkgs/servers/matrix-appservice-discord/yarn-dependencies.nix

[nixlore: this patch is 365852 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
diff --git a/pkgs/servers/matrix-appservice-discord/generate.sh b/pkgs/servers/matrix-appservice-discord/generate.sh
diff --git a/pkgs/servers/matrix-appservice-discord/node-composition.nix b/pkgs/servers/matrix-appservice-discord/node-composition.nix
diff --git a/pkgs/servers/matrix-appservice-discord/node-packages.nix b/pkgs/servers/matrix-appservice-discord/node-packages.nix
diff --git a/pkgs/servers/matrix-appservice-discord/package.json b/pkgs/servers/matrix-appservice-discord/package.json
diff --git a/pkgs/servers/matrix-appservice-discord/yarn-dependencies.nix b/pkgs/servers/matrix-appservice-discord/yarn-dependencies.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9474df2285f83e720ad2fd3e979d4458b6f1922c.patch
