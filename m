From: "Martin Zacho" <hi@martinzacho.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv: fix typo in booter.nix docs
Date: Mon, 04 Sep 2023 20:28:06 +0000
Message-ID: <253313.patch.bfdccb6298c5@nixpkgs.nixlore.dev>
In-Reply-To: <253313@nixpkgs.nixlore.dev>
References: <253313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253313/commits/bfdccb6298c5d8cd533fef37c9efe1c20bbfbf6a
X-GitHub-Login: mzacho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/booter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index f1d07e6461a9c..7fc1fa42b965c 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -8,7 +8,7 @@
 # special snowflake due to different authors writing in different times.]
 #
 # The second goal is consistency across each stdenv's stage functions. By
-# writing each stage it terms of the previous stage, commonalities between them
+# writing each stage in terms of the previous stage, commonalities between them
 # are more easily observable. [Before, there usually was a big attribute set
 # with each stage, and stages would access the previous stage by name.]
 #
