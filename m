From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update default.nix
Date: Fri, 30 Oct 2020 04:35:17 +0000
Message-ID: <102131.patch.718101583d0e@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/718101583d0e8dd1865b2bc5a935905e96777a09
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index e5574be8ab94..5a627c16f3eb 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -16,7 +16,8 @@ buildGoPackage rec {
   goDeps = ./deps.nix;
 
   meta = with lib; {
-    description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
+    description = "A private certificate authority (X.509 & SSH) & ACME server";
+    longDescription = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
     homepage = "https://smallstep.com/certificates/";
     license = licenses.asl20;
     maintainers = with maintainers; [ cmcdragonkai ];
