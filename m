From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-whatsapp: 0.5.0 -> 0.6.0
Date: Wed, 20 Jul 2022 21:47:29 +0000
Message-ID: <182271.patch.01d01b6bf728@nixpkgs.nixlore.dev>
In-Reply-To: <182271@nixpkgs.nixlore.dev>
References: <182271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182271/commits/01d01b6bf728ba76a302e38f7f5f54466aacad79
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mautrix/whatsapp/releases/tag/v0.6.0
(cherry picked from commit 670457fbdce33243bf75d3bcab66bdf905a1db9d)
---
 pkgs/servers/mautrix-whatsapp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mautrix-whatsapp/default.nix b/pkgs/servers/mautrix-whatsapp/default.nix
index 52fac7f963cd..493f067f0f92 100644
--- a/pkgs/servers/mautrix-whatsapp/default.nix
+++ b/pkgs/servers/mautrix-whatsapp/default.nix
@@ -2,18 +2,18 @@
 
 buildGoModule rec {
   pname = "mautrix-whatsapp";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "whatsapp";
     rev = "v${version}";
-    sha256 = "xKj1iKKzFQFjzXZGqoCDyuwXs55QNmnPdojgxy0dQTY=";
+    sha256 = "zhFc6BAurjrp0pHa48Eb8Iypww6o6YXPXp2ba2CXB6Q=";
   };
 
   buildInputs = [ olm ];
 
-  vendorSha256 = "svpUQQI9dDNQoL+LDoxhEch7dtNd20ojG3YHga1r15c=";
+  vendorSha256 = "EiaQDEsysTiXNHKhbfGVgVdMKgfdUHm48eooGR1rtQg=";
 
   doCheck = false;
 
