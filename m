From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update default.nix
Date: Fri, 30 Oct 2020 04:35:21 +0000
Message-ID: <102131.patch.607f82b1838f@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/607f82b1838f50f3ca7a057ea35effea69cafe96
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index f1394914fbd2..645b01e763a5 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -17,7 +17,10 @@ buildGoPackage rec {
 
   meta = with lib; {
     description = "A private certificate authority (X.509 & SSH) & ACME server";
-    longDescription = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
+    longDescription = ''
+      A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management,
+      so you can use TLS everywhere & SSO for SSH
+    '';
     homepage = "https://smallstep.com/certificates/";
     license = licenses.asl20;
     maintainers = with maintainers; [ cmcdragonkai ];
