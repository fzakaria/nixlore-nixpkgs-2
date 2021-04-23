From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jellyfin-web: init at 10.7.2
Date: Fri, 23 Apr 2021 14:05:14 +0000
Message-ID: <120344.patch.34fa46fba767@nixpkgs.nixlore.dev>
In-Reply-To: <120344@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344/commits/34fa46fba767cd3be3247a589403c98f05a45ed7
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/node-composition.nix |    17 +
 pkgs/servers/jellyfin/node-deps.nix        | 13609 +++++++++++++++++++
 pkgs/servers/jellyfin/web-update.sh        |    30 +
 pkgs/servers/jellyfin/web.nix              |    81 +
 pkgs/top-level/all-packages.nix            |     2 +
 5 files changed, 13739 insertions(+)
 create mode 100644 pkgs/servers/jellyfin/node-composition.nix
 create mode 100644 pkgs/servers/jellyfin/node-deps.nix
 create mode 100755 pkgs/servers/jellyfin/web-update.sh
 create mode 100644 pkgs/servers/jellyfin/web.nix

[nixlore: this patch is 539950 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/jellyfin/node-composition.nix b/pkgs/servers/jellyfin/node-composition.nix
diff --git a/pkgs/servers/jellyfin/node-deps.nix b/pkgs/servers/jellyfin/node-deps.nix
diff --git a/pkgs/servers/jellyfin/web-update.sh b/pkgs/servers/jellyfin/web-update.sh
diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/34fa46fba767cd3be3247a589403c98f05a45ed7.patch
