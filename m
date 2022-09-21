From: "Aditya" <bluenerd@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-edge: 104.0.1293.54 -> 105.0.1343.42
Date: Wed, 21 Sep 2022 13:59:04 +0000
Message-ID: <192252.patch.8f6f79f43783@nixpkgs.nixlore.dev>
In-Reply-To: <192252@nixpkgs.nixlore.dev>
References: <192252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192252/commits/8f6f79f43783b8c600382797798070194db4a8a4
X-GitHub-Login: akr2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 6088d761748f..12aeadbca109 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,20 +1,20 @@
 {
   beta = import ./browser.nix {
     channel = "beta";
-    version = "104.0.1293.44";
+    version = "106.0.1370.17";
     revision = "1";
-    sha256 = "sha256:01accsknks9ss2v9sn5lx5w1nrmn90rindi9jkfn5i387ssf8p4v";
+    sha256 = "sha256:0g9w3a7znc3iq0y27drjv5l45zk8lm0c1djd1r30iijln8a1diak";
   };
   dev = import ./browser.nix {
     channel = "dev";
-    version = "105.0.1343.4";
+    version = "107.0.1375.0";
     revision = "1";
-    sha256 = "sha256:0bz2zx11v52izv2sf6q40jnpajmzw3r67h4ggmg0pw6g0d4ridva";
+    sha256 = "sha256:1a014jyrk5f11dr2s2mf1m8kfq39rbc5rh0bkmclbwsl83rdfdi4";
   };
   stable = import ./browser.nix {
     channel = "stable";
-    version = "104.0.1293.54";
+    version = "105.0.1343.42";
     revision = "1";
-    sha256 = "sha256:1i5h0y9dx3dlks6qnz466axbhyvrc0wfxncfz0n62a32fdj0aswi";
+    sha256 = "sha256:18jnq1q65989xl98j2n3wlim0j00krkjxxnkfx2h7kymqjgysm6d";
   };
 }
