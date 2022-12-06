From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nodePackages."@ansible/ansible-language-server": drop
Date: Tue, 06 Dec 2022 20:30:47 +0000
Message-ID: <204850.patch.3a5e1d626cea@nixpkgs.nixlore.dev>
In-Reply-To: <204850@nixpkgs.nixlore.dev>
References: <204850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204850/commits/3a5e1d626cea9459a8e4ce65ef1ba77bbeef61e9
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in favor of `ansible-language-server` built using buildNpmPackage.
---
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           | 14666 ++++++++--------
 2 files changed, 6901 insertions(+), 7766 deletions(-)

[nixlore: this patch is 1294844 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3a5e1d626cea9459a8e4ce65ef1ba77bbeef61e9.patch
