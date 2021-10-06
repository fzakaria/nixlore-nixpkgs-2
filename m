From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: generate package.xml
Date: Wed, 06 Oct 2021 05:40:23 +0000
Message-ID: <140715.patch.ac211a07b26a@nixpkgs.nixlore.dev>
In-Reply-To: <140715@nixpkgs.nixlore.dev>
References: <140715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140715/commits/ac211a07b26a5f4e0415ef10fa906b8be5953286
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate a package.xml for each Android package. This is used by misc
tools to discover what packages the SDK contains.
---
 .../androidenv/deploy-androidpackage.nix      |   5 +-
 pkgs/development/mobile/androidenv/mkrepo.rb  |  43 +++
 pkgs/development/mobile/androidenv/repo.json  | 336 ++++++++++++++++--
 3 files changed, 357 insertions(+), 27 deletions(-)

[nixlore: this patch is 380937 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackage.nix b/pkgs/development/mobile/androidenv/deploy-androidpackage.nix
diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ac211a07b26a5f4e0415ef10fa906b8be5953286.patch
