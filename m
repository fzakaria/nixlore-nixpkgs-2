From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.holidays: add myself as maintainer
Date: Tue, 22 Aug 2023 07:08:44 +0000
Message-ID: <250693.patch.2600ae27f1a8@nixpkgs.nixlore.dev>
In-Reply-To: <250693@nixpkgs.nixlore.dev>
References: <250693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250693/commits/2600ae27f1a83f9ee6e250b47e911b5732a484e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 4691204c5f281..72ceaad78ec96 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/dr-prodigy/python-holidays";
     changelog = "https://github.com/dr-prodigy/python-holidays/releases/tag/v.${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ jluttine ];
+    maintainers = with maintainers; [ fab jluttine ];
   };
 }
 
