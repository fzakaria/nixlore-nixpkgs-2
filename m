From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: pin webassemblyjs to 1.11.1
Date: Thu, 04 Aug 2022 06:53:44 +0000
Message-ID: <185101.patch.d763334cb374@nixpkgs.nixlore.dev>
In-Reply-To: <185101@nixpkgs.nixlore.dev>
References: <185101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185101/commits/d763334cb3744e02db3dfe92af8a802b7de6bf27
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/184913
---
 .../node-packages/main-programs.nix           |     8 +-
 .../node-packages/node-packages.json          |     8 +-
 .../node-packages/node-packages.nix           | 17441 ++++++++--------
 pkgs/top-level/all-packages.nix               |     8 +-
 4 files changed, 9132 insertions(+), 8333 deletions(-)

[nixlore: this patch is 1485564 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d763334cb3744e02db3dfe92af8a802b7de6bf27.patch
