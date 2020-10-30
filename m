From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Update 0.15.nix
Date: Fri, 30 Oct 2020 04:35:22 +0000
Message-ID: <102131.patch.7ab0dc1dbf70@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/7ab0dc1dbf70e1fe6be5c928a7a34ee174479a5b
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/0.15.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
index d5cde98cf4eb..85cca70c4f6d 100644
--- a/pkgs/tools/security/step-ca/0.15.nix
+++ b/pkgs/tools/security/step-ca/0.15.nix
@@ -30,7 +30,10 @@ buildGoModule {
 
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
