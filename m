From: "Yuriy Chernyshov" <georgthegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update spdlog to 1.6.0
Date: Thu, 28 May 2020 08:00:18 +0000
Message-ID: <89087.patch.331ce6981b00@nixpkgs.nixlore.dev>
In-Reply-To: <89087@nixpkgs.nixlore.dev>
References: <89087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89087/commits/331ce6981b002baba1140cbcaaa8884ba7db17e1
X-GitHub-Login: georgthegreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spdlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
index 1839bb7bff16..add1dcf10cb0 100644
--- a/pkgs/development/libraries/spdlog/default.nix
+++ b/pkgs/development/libraries/spdlog/default.nix
@@ -35,8 +35,8 @@ let
 in
 {
   spdlog_1 = generic {
-    version = "1.4.2";
-    sha256 = "1qc3rphvik44136ms0gjq2wmkl6qglri4fqxlhr2l5jwm8zhr8fc";
+    version = "1.6.0";
+    sha256 = "15fn8nd9xj7wrxcg9n4fjffid790qg2m366rx2lq2fc9v9walrxs";
   };
 
   spdlog_0 = generic {
