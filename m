From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] added requirements
Date: Mon, 30 Jan 2023 15:48:01 +0000
Message-ID: <213598.patch.15c085b078cd@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598/commits/15c085b078cd45fb2436369b23d5cc03695d044c
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bdf93d4e6d29..7a6b7d41b1d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9968,6 +9968,12 @@
     github = "MrTarantoga";
     githubId = 53876219;
   };
+  mrtuxa = {
+    email = "mrtuxa@leipzig.freifunk.net";
+    name = "mrtuxa";
+    github = "mrtuxa";
+    githubId = 69870860;
+  };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
     github = "mrVanDalo";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4843b988fc3d..593471d0a57e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38886,4 +38886,6 @@ with pkgs;
   resgate = callPackage ../servers/resgate { };
 
   oversteer = callPackage ../applications/misc/oversteer { };
+
+  concord = callPackage ../development/development/concord { };
 }
