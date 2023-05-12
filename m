From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] habitat: 0.90.6 -> 1.1.652, fix build, unpin openssl
Date: Fri, 12 May 2023 20:15:53 +0000
Message-ID: <231526.patch.97177ab8c143@nixpkgs.nixlore.dev>
In-Reply-To: <231526@nixpkgs.nixlore.dev>
References: <231526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231526/commits/97177ab8c143a807b34ad484fe337ec1b9f2a637
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/habitat-sh/habitat/compare/0.90.6...1.6.652

Changelog: https://github.com/habitat-sh/habitat/blob/1.6.652/CHANGELOG.md
---
 .../networking/cluster/habitat/Cargo.lock     | 5037 ++++++++---------
 .../networking/cluster/habitat/default.nix    |   57 +-
 pkgs/top-level/all-packages.nix               |    4 +-
 3 files changed, 2513 insertions(+), 2585 deletions(-)

[nixlore: this patch is 289911 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/habitat/Cargo.lock b/pkgs/applications/networking/cluster/habitat/Cargo.lock
diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/97177ab8c143a807b34ad484fe337ec1b9f2a637.patch
