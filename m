From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update 0.15.nix
Date: Fri, 30 Oct 2020 04:35:18 +0000
Message-ID: <102131.patch.4cec1d13a877@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/4cec1d13a877d36af284b8d89177aa9a57d3f5d0
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update description
---
 pkgs/tools/security/step-ca/0.15.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
index 988f8c64a95a..af4556c175e9 100644
--- a/pkgs/tools/security/step-ca/0.15.nix
+++ b/pkgs/tools/security/step-ca/0.15.nix
@@ -29,10 +29,11 @@ buildGoModule {
   '';
 
   meta = with lib; {
-    description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
+    description = "A private certificate authority (X.509 & SSH) & ACME server";
+    longDescription = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
     homepage = "https://smallstep.com/certificates/";
     license = licenses.asl20;
     maintainers = with maintainers; [ cmcdragonkai ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = with platforms; platforms.linux ++ platforms.darwin;
   };
 }
