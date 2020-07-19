From: "Marco Orovecchia" <marco@orovecchia.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioharmony: 0.2.3 -> 0.2.5
Date: Sun, 19 Jul 2020 08:29:48 +0000
Message-ID: <93464.patch.7ccb56a6a066@nixpkgs.nixlore.dev>
In-Reply-To: <93464@nixpkgs.nixlore.dev>
References: <93464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93464/commits/7ccb56a6a066f515681e528b3cf198137f168a71
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioharmony/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
index 09b6919495de..c0be6bf1455d 100644
--- a/pkgs/development/python-modules/aioharmony/default.nix
+++ b/pkgs/development/python-modules/aioharmony/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "aioharmony";
-  version = "0.2.3";
+  version = "0.2.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "445323810978454ba3b32be53ba6b43cf9948586de3f9734b8743b55858b3cc7";
+    sha256 = "11mv52dwyccza09nbh2l7r9l3k06c5rzml3zinqbyznfxg3gaxi0";
   };
 
   disabled = !isPy3k;
