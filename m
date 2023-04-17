From: "Nuno Alves" <nuno.alves02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.rust-analyzer-build-deps: fix path
Date: Mon, 17 Apr 2023 14:07:47 +0000
Message-ID: <226651.patch.f5b184194a0b@nixpkgs.nixlore.dev>
In-Reply-To: <226651@nixpkgs.nixlore.dev>
References: <226651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226651/commits/f5b184194a0be56c5d4d7699fe5b2d343cafbe7d
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Path to package.json has been changed at PR (#221878).
---
 .../node-packages/node-packages.json          |     2 +-
 .../node-packages/node-packages.nix           | 13041 +++++++++-------
 2 files changed, 7275 insertions(+), 5768 deletions(-)

[nixlore: this patch is 1211617 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5b184194a0be56c5d4d7699fe5b2d343cafbe7d.patch
