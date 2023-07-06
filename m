From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] guglielmo: add mainProgram to meta
Date: Thu, 06 Jul 2023 18:56:31 +0000
Message-ID: <241963.patch.56496591219b@nixpkgs.nixlore.dev>
In-Reply-To: <241963@nixpkgs.nixlore.dev>
References: <241963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241963/commits/56496591219bb1cd35629288070dcdb8a8eb3c58
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/guglielmo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/radio/guglielmo/default.nix b/pkgs/applications/radio/guglielmo/default.nix
index f449fc061d3b..786bf6b18439 100644
--- a/pkgs/applications/radio/guglielmo/default.nix
+++ b/pkgs/applications/radio/guglielmo/default.nix
@@ -51,5 +51,6 @@ mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = [ maintainers.markuskowa ];
     platforms =  platforms.linux;
+    mainProgram = "guglielmo";
   };
 }
