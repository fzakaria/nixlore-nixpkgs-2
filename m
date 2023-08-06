From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages: Add German plugin translations
Date: Sun, 06 Aug 2023 21:03:42 +0000
Message-ID: <247579.patch.98f05992e9f3@nixpkgs.nixlore.dev>
In-Reply-To: <247579@nixpkgs.nixlore.dev>
References: <247579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247579/commits/98f05992e9f30ce10db021530e5db0d43d5eba52
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix |     2 +
 .../web-apps/wordpress/packages/default.nix   |     6 +-
 .../web-apps/wordpress/packages/generate.sh   |     4 +-
 ...e_DE-08a44c15ee3a7292b50075342bd24e4d.json |     1 +
 ...e_DE-0a4bb8923159c24b6b81b7117b766072.json |     1 +
 ...e_DE-1bac79e646a8bf4081a5011ab72d5807.json |     1 +
 ...e_DE-1c7420c5c99c6ed7a03f7b6f7fe38302.json |     1 +
 ...e_DE-27f144e22b9d44c9b4e55a0d29e11244.json |     1 +
 ...e_DE-2830d0baff716a2e4109fd6df428a8a8.json |     1 +
 ...e_DE-3153f9d7b8b535d28b6244187d8fe611.json |     1 +
 ...e_DE-4ecdb48266dceea37c977503447f349c.json |     1 +
 ...e_DE-554ecab996622b1334be87a17ae022de.json |     1 +
 ...e_DE-62e43f7d6792ea2be029a71950464bf3.json |     1 +
 ...e_DE-69677086a93fca1f16db30b2da0d6c44.json |     1 +
 ...e_DE-6e3b64de0dc39291801ea2bbc8aaa40e.json |     1 +
 ...e_DE-8d7cc819888d3ac362c235ff94809c9a.json |     1 +
 ...e_DE-95040824fe31ba694278a70050adaa46.json |     1 +
 ...e_DE-a10b91e0b186c0a8ec1f9c913319c624.json |     1 +
 ...e_DE-a92df450dcecb4ab69728221dfbe2cc1.json |     1 +
 ...e_DE-ba4064db8ab113111b65050d6a9cdd2c.json |     1 +
 ...e_DE-bf3e383be435d83a2459a4462233b979.json |     1 +
 ...e_DE-c5dc571685340e9b475a95252117d2c7.json |     1 +
 ...e_DE-c6f94343b6379d3dda4a697514e96d02.json |     1 +
 ...e_DE-d1114d13658cd1116d9e4f79f56ea595.json |     1 +
 ...e_DE-d22c30dba935395cccce55a08f020343.json |     1 +
 ...e_DE-db7f39b584eeeb1e17097396bd63d618.json |     1 +
 ...e_DE-e48297939dadcf2a16dec6bb472204f5.json |     1 +
 ...e_DE-f2b234a1eb36d7500074cd58bfbd9b1c.json |     1 +
 ...e_DE-f2fec8be18a8ebb735f851bee375cb5f.json |     1 +
 ...e_DE-f6670db2c5ad7c2c86f45179f56a7ca9.json |     1 +
 .../wordpress/packages/jetpack-de_DE.mo       |   Bin 0 -> 392666 bytes
 .../wordpress/packages/jetpack-de_DE.po       | 16029 ++++++++++++++++
 .../wordpress/packages/languages.json         |    12 +-
 .../web-apps/wordpress/packages/plugins.json  |   100 +-
 34 files changed, 16120 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-08a44c15ee3a7292b50075342bd24e4d.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-0a4bb8923159c24b6b81b7117b766072.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-1bac79e646a8bf4081a5011ab72d5807.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-1c7420c5c99c6ed7a03f7b6f7fe38302.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-27f144e22b9d44c9b4e55a0d29e11244.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-2830d0baff716a2e4109fd6df428a8a8.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-3153f9d7b8b535d28b6244187d8fe611.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-4ecdb48266dceea37c977503447f349c.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-554ecab996622b1334be87a17ae022de.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-62e43f7d6792ea2be029a71950464bf3.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-69677086a93fca1f16db30b2da0d6c44.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-6e3b64de0dc39291801ea2bbc8aaa40e.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-8d7cc819888d3ac362c235ff94809c9a.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-95040824fe31ba694278a70050adaa46.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-a10b91e0b186c0a8ec1f9c913319c624.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-a92df450dcecb4ab69728221dfbe2cc1.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-ba4064db8ab113111b65050d6a9cdd2c.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-bf3e383be435d83a2459a4462233b979.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-c5dc571685340e9b475a95252117d2c7.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-c6f94343b6379d3dda4a697514e96d02.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-d1114d13658cd1116d9e4f79f56ea595.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-d22c30dba935395cccce55a08f020343.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-db7f39b584eeeb1e17097396bd63d618.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-e48297939dadcf2a16dec6bb472204f5.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f2b234a1eb36d7500074cd58bfbd9b1c.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f2fec8be18a8ebb735f851bee375cb5f.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f6670db2c5ad7c2c86f45179f56a7ca9.json
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE.mo
 create mode 100644 pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE.po

[nixlore: this patch is 1668321 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
diff --git a/pkgs/servers/web-apps/wordpress/packages/generate.sh b/pkgs/servers/web-apps/wordpress/packages/generate.sh
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-08a44c15ee3a7292b50075342bd24e4d.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-08a44c15ee3a7292b50075342bd24e4d.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-0a4bb8923159c24b6b81b7117b766072.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-0a4bb8923159c24b6b81b7117b766072.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-1bac79e646a8bf4081a5011ab72d5807.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-1bac79e646a8bf4081a5011ab72d5807.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-1c7420c5c99c6ed7a03f7b6f7fe38302.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-1c7420c5c99c6ed7a03f7b6f7fe38302.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-27f144e22b9d44c9b4e55a0d29e11244.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-27f144e22b9d44c9b4e55a0d29e11244.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-2830d0baff716a2e4109fd6df428a8a8.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-2830d0baff716a2e4109fd6df428a8a8.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-3153f9d7b8b535d28b6244187d8fe611.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-3153f9d7b8b535d28b6244187d8fe611.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-4ecdb48266dceea37c977503447f349c.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-4ecdb48266dceea37c977503447f349c.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-554ecab996622b1334be87a17ae022de.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-554ecab996622b1334be87a17ae022de.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-62e43f7d6792ea2be029a71950464bf3.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-62e43f7d6792ea2be029a71950464bf3.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-69677086a93fca1f16db30b2da0d6c44.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-69677086a93fca1f16db30b2da0d6c44.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-6e3b64de0dc39291801ea2bbc8aaa40e.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-6e3b64de0dc39291801ea2bbc8aaa40e.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-8d7cc819888d3ac362c235ff94809c9a.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-8d7cc819888d3ac362c235ff94809c9a.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-95040824fe31ba694278a70050adaa46.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-95040824fe31ba694278a70050adaa46.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-a10b91e0b186c0a8ec1f9c913319c624.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-a10b91e0b186c0a8ec1f9c913319c624.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-a92df450dcecb4ab69728221dfbe2cc1.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-a92df450dcecb4ab69728221dfbe2cc1.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-ba4064db8ab113111b65050d6a9cdd2c.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-ba4064db8ab113111b65050d6a9cdd2c.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-bf3e383be435d83a2459a4462233b979.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-bf3e383be435d83a2459a4462233b979.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-c5dc571685340e9b475a95252117d2c7.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-c5dc571685340e9b475a95252117d2c7.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-c6f94343b6379d3dda4a697514e96d02.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-c6f94343b6379d3dda4a697514e96d02.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-d1114d13658cd1116d9e4f79f56ea595.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-d1114d13658cd1116d9e4f79f56ea595.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-d22c30dba935395cccce55a08f020343.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-d22c30dba935395cccce55a08f020343.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-db7f39b584eeeb1e17097396bd63d618.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-db7f39b584eeeb1e17097396bd63d618.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-e48297939dadcf2a16dec6bb472204f5.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-e48297939dadcf2a16dec6bb472204f5.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f2b234a1eb36d7500074cd58bfbd9b1c.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f2b234a1eb36d7500074cd58bfbd9b1c.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f2fec8be18a8ebb735f851bee375cb5f.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f2fec8be18a8ebb735f851bee375cb5f.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f6670db2c5ad7c2c86f45179f56a7ca9.json b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE-f6670db2c5ad7c2c86f45179f56a7ca9.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE.mo b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE.mo
diff --git a/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE.po b/pkgs/servers/web-apps/wordpress/packages/jetpack-de_DE.po
diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/98f05992e9f30ce10db021530e5db0d43d5eba52.patch
