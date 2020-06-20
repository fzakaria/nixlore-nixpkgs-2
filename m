From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] Fix cpu-throttling service file reference
Date: Sat, 20 Jun 2020 11:12:09 +0000
Message-ID: <91160.patch.7f17d649cc60@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/7f17d649cc60b3e480dfad935871cf9762ea91a8
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lenovo/thinkpad/x1/6th-gen/default.nix b/lenovo/thinkpad/x1/6th-gen/default.nix
index 4fc8ece4aef0..1be069a87e61 100644
--- a/lenovo/thinkpad/x1/6th-gen/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/default.nix
@@ -7,7 +7,7 @@
 {
   imports = [
     ../.
-    ../../cpu-throttling.nix
+    ../../cpu-throttling-bug.nix
     ../../acpi_call.nix
   ];
 
