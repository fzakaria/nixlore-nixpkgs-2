From: "QJoly" <github@thoughtless.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix conflict
Date: Tue, 30 May 2023 06:15:20 +0000
Message-ID: <234942.patch.ed61d8522828@nixpkgs.nixlore.dev>
In-Reply-To: <234942@nixpkgs.nixlore.dev>
References: <234942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234942/commits/ed61d85228281e27b6cc6b089609cf98b4133d05
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2305.section.md   |     2 -
 .../release-notes/rl-2305.section.md.orig     |   680 +
 .../terraform-providers/providers.json        |    34 +-
 .../terraform-providers/providers.json.orig   |  1277 +
 pkgs/top-level/all-packages.nix               |    14 +-
 pkgs/top-level/all-packages.nix.orig          | 40729 ++++++++++++++++
 6 files changed, 42704 insertions(+), 32 deletions(-)
 create mode 100644 nixos/doc/manual/release-notes/rl-2305.section.md.orig
 create mode 100644 pkgs/applications/networking/cluster/terraform-providers/providers.json.orig
 create mode 100644 pkgs/top-level/all-packages.nix.orig

[nixlore: this patch is 1493788 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md.orig b/nixos/doc/manual/release-notes/rl-2305.section.md.orig
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json.orig b/pkgs/applications/networking/cluster/terraform-providers/providers.json.orig
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/all-packages.nix.orig b/pkgs/top-level/all-packages.nix.orig

The whole patch: https://github.com/NixOS/nixpkgs/commit/ed61d85228281e27b6cc6b089609cf98b4133d05.patch
