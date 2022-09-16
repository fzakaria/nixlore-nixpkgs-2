From: "Alexander Sieg" <6298052+xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/rust/cargo-espmonitor/default.nix
Date: Fri, 16 Sep 2022 12:49:27 +0000
Message-ID: <191487.patch.e468c7f795d3@nixpkgs.nixlore.dev>
In-Reply-To: <191487@nixpkgs.nixlore.dev>
References: <191487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191487/commits/e468c7f795d30ebedc480c0c11515c5dc052816b
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/development/tools/rust/cargo-espmonitor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-espmonitor/default.nix b/pkgs/development/tools/rust/cargo-espmonitor/default.nix
index a09941196de8..55f4df99c6e4 100644
--- a/pkgs/development/tools/rust/cargo-espmonitor/default.nix
+++ b/pkgs/development/tools/rust/cargo-espmonitor/default.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Cargo tool for monitoring ESP32/ESP8266 execution";
     homepage = "https://github.com/esp-rs/espmonitor";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ xanderio ];
   };
 }
