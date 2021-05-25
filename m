From: "Enrico Tassi" <Enrico.Tassi@Inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coq-elpi: clarify license
Date: Tue, 25 May 2021 08:40:03 +0000
Message-ID: <124350.patch.87597f325bf4@nixpkgs.nixlore.dev>
In-Reply-To: <124350@nixpkgs.nixlore.dev>
References: <124350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124350/commits/87597f325bf4cf44df12d6cf8e901344bf7e9fac
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-elpi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index da8f9fdc5581..5bf0cd8f8351 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -47,6 +47,6 @@ in mkCoqDerivation {
   meta = {
     description = "Coq plugin embedding ELPI.";
     maintainers = [ maintainers.cohencyril ];
-    license = licenses.lgpl21;
+    license = licenses.lgpl21Plus;
   };
 }
