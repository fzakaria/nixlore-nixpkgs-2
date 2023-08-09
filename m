From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egglog: unstable-2023-07-19 -> unstable-2023-08-09
Date: Wed, 09 Aug 2023 20:48:56 +0000
Message-ID: <248197.patch.a69648b581d1@nixpkgs.nixlore.dev>
In-Reply-To: <248197@nixpkgs.nixlore.dev>
References: <248197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248197/commits/a69648b581d1e089cdb80f6e30dae6b79c2bc5f7
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/egraphs-good/egglog/compare/9fe03ad35a2a975a2c9140a641ba91266b7a72ce...de31786679e3fa879e37c324e7eb54d76466f61f
---
 pkgs/applications/science/logic/egglog/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/egglog/default.nix b/pkgs/applications/science/logic/egglog/default.nix
index 65dbcd5a1b43..b976cc3462f3 100644
--- a/pkgs/applications/science/logic/egglog/default.nix
+++ b/pkgs/applications/science/logic/egglog/default.nix
@@ -5,13 +5,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "egglog";
-  version = "unstable-2023-07-19";
+  version = "unstable-2023-08-09";
 
   src = fetchFromGitHub {
     owner = "egraphs-good";
     repo = "egglog";
-    rev = "9fe03ad35a2a975a2c9140a641ba91266b7a72ce";
-    hash = "sha256-9JeJJdZW8ecogReJzQrp3hFkK/pp/+pLxJMNREWuiyI=";
+    rev = "de31786679e3fa879e37c324e7eb54d76466f61f";
+    hash = "sha256-mskFjDTkmHwaGWMpwW2DTD64vLvWGZJYgy9smEbhFwI=";
   };
 
   cargoLock = {
