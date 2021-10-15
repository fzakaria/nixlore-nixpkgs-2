From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] impressive: mark as broken
Date: Fri, 15 Oct 2021 19:20:39 +0000
Message-ID: <141794.patch.ed7ee8f809e1@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794/commits/ed7ee8f809e1ab7a2a8a25d1760b0059ee35055f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/impressive/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/impressive/default.nix b/pkgs/applications/office/impressive/default.nix
index f46d893d8948..32f1dbfdeced 100644
--- a/pkgs/applications/office/impressive/default.nix
+++ b/pkgs/applications/office/impressive/default.nix
@@ -40,6 +40,7 @@ in stdenv.mkDerivation {
     '';
 
     meta = {
+      broken = true; # 2021-10-19
       description = "Impressive, an effect-rich presentation tool for PDFs";
 
       longDescription = ''
