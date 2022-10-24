From: "Simon Kohlmeyer" <simon.kohlmeyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311: 3.11.0rc2 -> 3.11.0
Date: Mon, 24 Oct 2022 21:53:12 +0000
Message-ID: <197623.patch.be024cf7da6b@nixpkgs.nixlore.dev>
In-Reply-To: <197623@nixpkgs.nixlore.dev>
References: <197623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197623/commits/be024cf7da6b4edd7e18f92d9cbf824af4af2600
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index cc35fbc5804e..f770f3fb52d7 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -215,9 +215,9 @@ in {
       major = "3";
       minor = "11";
       patch = "0";
-      suffix = "rc2";
+      suffix = "";
     };
-    sha256 = "sha256-JbNcx9gsWtNNhnsXmhwWldEpvl7RSiHka2t/I1CotJA=";
+    sha256 = "sha256-pX3ILXc1hhe6ZbmEHO4eO0QfOGw3id3AZ27KB38pUcM=";
     inherit (darwin) configd;
     inherit passthruFun;
   };
