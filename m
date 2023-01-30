From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] changed the path
Date: Mon, 30 Jan 2023 15:48:02 +0000
Message-ID: <213598.patch.91af27ebb195@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598/commits/91af27ebb19594db1c536fc4d5af69845b1ec615
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 593471d0a57e..55c51a00e414 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38887,5 +38887,5 @@ with pkgs;
 
   oversteer = callPackage ../applications/misc/oversteer { };
 
-  concord = callPackage ../development/development/concord { };
+  concord = callPackage ../development/libraries/concord { };
 }
