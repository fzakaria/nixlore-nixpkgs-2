From: "Sophie Tauchert" <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.1.7 -> 4.1.8
Date: Tue, 19 Sep 2023 18:36:53 +0000
Message-ID: <256161.patch.a95c07be4bb5@nixpkgs.nixlore.dev>
In-Reply-To: <256161@nixpkgs.nixlore.dev>
References: <256161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256161/commits/a95c07be4bb56d6d4c371496ece390c096778d02
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc400479c83170f94c3f755789c7574441c48a60)
---
 pkgs/servers/mastodon/source.nix  | 4 ++--
 pkgs/servers/mastodon/version.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index e0920eadf5f2..c203852a76d1 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -3,8 +3,8 @@
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
-    rev = "v4.1.7";
-    hash = "sha256-afGv7/Cl7bxbHvLXrtpZPlG4oJeL7LgQQKXBBt3LRSo=";
+    rev = "v4.1.8";
+    hash = "sha256-L4ikr270hXpTgh9DAyN9c5wzj/93urulcG9bTxwNOFw=";
   };
 in applyPatches {
   inherit src;
diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
index 2d0483ea06a4..a7c64b1833f5 100644
--- a/pkgs/servers/mastodon/version.nix
+++ b/pkgs/servers/mastodon/version.nix
@@ -1 +1 @@
-"4.1.7"
+"4.1.8"
