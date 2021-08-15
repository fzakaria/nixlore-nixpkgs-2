From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] listadmin: fix deprecation
Date: Sun, 15 Aug 2021 15:26:58 +0000
Message-ID: <134225.patch.321045ad35d8@nixpkgs.nixlore.dev>
In-Reply-To: <134225@nixpkgs.nixlore.dev>
References: <134225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134225/commits/321045ad35d88939d60c440f7471660532bf2149
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/listadmin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/listadmin/default.nix b/pkgs/applications/networking/listadmin/default.nix
index f33b6ff0a1c4..a59f65995e2e 100644
--- a/pkgs/applications/networking/listadmin/default.nix
+++ b/pkgs/applications/networking/listadmin/default.nix
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
 
     wrapProgram $out/bin/listadmin \
       --prefix PERL5LIB : "${with perl.pkgs; makeFullPerlPath [
-        TextReform NetINET6Glue LWPProtocolhttps
+        TextReform NetINET6Glue LWPProtocolHttps
         ]}"
   '';
 
