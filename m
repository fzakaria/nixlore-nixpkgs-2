From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component-packages
Date: Sat, 24 Sep 2022 21:57:50 +0000
Message-ID: <192833.patch.75954226eb8e@nixpkgs.nixlore.dev>
In-Reply-To: <192833@nixpkgs.nixlore.dev>
References: <192833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192833/commits/75954226eb8eb8acfb91840768b647798dce1611
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 2efbd6a5bfe2..569d8d70473a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -329,7 +329,8 @@
       zeroconf
     ];
     "braviatv" = ps: with ps; [
-    ]; # missing inputs: pybravia
+      pybravia
+    ];
     "broadlink" = ps: with ps; [
       broadlink
     ];
@@ -3474,6 +3475,7 @@
     "bmw_connected_drive"
     "bond"
     "bosch_shc"
+    "braviatv"
     "broadlink"
     "brother"
     "brunt"
