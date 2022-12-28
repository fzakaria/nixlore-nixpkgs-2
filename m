From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superd: 0.7 -> 0.7.1
Date: Wed, 28 Dec 2022 16:36:07 +0000
Message-ID: <208125.patch.b2025a306f8e@nixpkgs.nixlore.dev>
In-Reply-To: <208125@nixpkgs.nixlore.dev>
References: <208125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208125/commits/b2025a306f8ef05ed7f98141466a29d13797c9cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/superd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/superd/default.nix b/pkgs/misc/superd/default.nix
index 105d7278e5bb..be018cb24126 100644
--- a/pkgs/misc/superd/default.nix
+++ b/pkgs/misc/superd/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "superd";
-  version = "0.7";
+  version = "0.7.1";
 
   src = fetchFromSourcehut {
     owner = "~craftyguy";
     repo = pname;
     rev = version;
-    hash = "sha256-XSB6qgepWhus15lOP9GzbiNoOCSsy6xLij7ic3LFs1E=";
+    hash = "sha256-5g9Y1Lpxp9cUe0sNvU5CdsTGcN+j00gIKPO9pD5j8uM=";
   };
 
   vendorHash = "sha256-Oa99U3THyWLjH+kWMQAHO5QAS2mmtY7M7leej+gnEqo=";
