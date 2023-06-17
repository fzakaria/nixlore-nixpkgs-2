From: "Hollow Man" <hollowman@opensuse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-pdf: 0.1.6 -> 0.1.7
Date: Sat, 17 Jun 2023 17:43:40 +0000
Message-ID: <238308.patch.8ed3f9fb0aff@nixpkgs.nixlore.dev>
In-Reply-To: <238308@nixpkgs.nixlore.dev>
References: <238308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238308/commits/8ed3f9fb0aff887280c8ec23f66e67157a02b5f7
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hollow Man <hollowman@opensuse.org>
---
 pkgs/tools/text/mdbook-pdf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mdbook-pdf/default.nix b/pkgs/tools/text/mdbook-pdf/default.nix
index 5f3a1915b7b1..9ff9a80214f3 100644
--- a/pkgs/tools/text/mdbook-pdf/default.nix
+++ b/pkgs/tools/text/mdbook-pdf/default.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-pdf";
-  version = "0.1.6";
+  version = "0.1.7";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-eaZ4LlswbVgC/pOZH3cevxGzlgKXFJnvcNMovqCEBOc=";
+    hash = "sha256-3hyvLLBcS7MLAL707tkvW8LGue/x9DudOYhJDDqAdRg=";
   };
 
-  cargoHash = "sha256-mj1heP231CWad6Uy4g9TCcDVj8f86Pf689kuePbzfBg=";
+  cargoHash = "sha256-ecIaKSrkqUsQWchkm9uCTXLuQabzGmEz1UqDR13vX8Y=";
 
   nativeBuildInputs = [
     pkg-config
