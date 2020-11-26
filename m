From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/71] Add crossPkgs.aarch64-darwin
Date: Thu, 26 Nov 2020 11:43:25 +0000
Message-ID: <105026.patch.3a3df3146e24@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026/commits/3a3df3146e244b6b36a5fa10e2c4890a59fce3b2
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index d5f2f2068b45..6a8f4e091aae 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -240,6 +240,12 @@ rec {
     useiOSPrebuilt = true;
   };
 
+  aarch64-darwin = {
+    config = "aarch64-apple-darwin";
+    xcodePlatform = "MacOSX";
+    platform = {};
+  };
+
   #
   # Windows
   #
