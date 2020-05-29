From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Change to non-versioned node-packages generate.sh
Date: Fri, 29 May 2020 20:17:12 +0000
Message-ID: <89184.patch.8a03e80ea7cb@nixpkgs.nixlore.dev>
In-Reply-To: <89184@nixpkgs.nixlore.dev>
References: <89184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89184/commits/8a03e80ea7cbabfaaa31c5fc395dd9e1f4eaf4a1
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/node-packages/composition.nix |    17 +
 pkgs/development/node-packages/default.nix    |   129 +
 pkgs/development/node-packages/generate.sh    |     4 +-
 .../node-packages/node-packages.json          |   203 +
 .../node-packages/node-packages.nix           | 85335 ++++++++++++++++
 5 files changed, 85685 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/node-packages/composition.nix
 create mode 100644 pkgs/development/node-packages/default.nix
 create mode 100644 pkgs/development/node-packages/node-packages.json
 create mode 100644 pkgs/development/node-packages/node-packages.nix

[nixlore: this patch is 3033716 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8a03e80ea7cbabfaaa31c5fc395dd9e1f4eaf4a1.patch
