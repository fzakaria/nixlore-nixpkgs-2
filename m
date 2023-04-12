From: "Dennis" <52411861+DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/invoicegenerator/default.nix
Date: Wed, 12 Apr 2023 09:42:00 +0000
Message-ID: <225872.patch.a53e3d508104@nixpkgs.nixlore.dev>
In-Reply-To: <225872@nixpkgs.nixlore.dev>
References: <225872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225872/commits/a53e3d5081044173a0a26d0304d95cd9364e4f7c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/invoicegenerator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/invoicegenerator/default.nix b/pkgs/development/python-modules/invoicegenerator/default.nix
index 84de97db37ff..30e1615d7c52 100644
--- a/pkgs/development/python-modules/invoicegenerator/default.nix
+++ b/pkgs/development/python-modules/invoicegenerator/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "This is library to generate a simple invoices.";
+    description = "A library to generate a simple invoices";
     homepage = "https://github.com/by-cx/InvoiceGenerator";
     changelog = "https://github.com/by-cx/InvoiceGenerator/releases/tag/v${version}";
     license = licenses.bsd3;
