From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gpredict: add mainProgram to meta
Date: Thu, 06 Jul 2023 18:56:35 +0000
Message-ID: <241963.patch.bba88fb27e6a@nixpkgs.nixlore.dev>
In-Reply-To: <241963@nixpkgs.nixlore.dev>
References: <241963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241963/commits/bba88fb27e6a6b7d703d0f9a872b3311f7f08308
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gpredict/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
index 1fd2d4ac2adc..24197245041f 100644
--- a/pkgs/applications/science/astronomy/gpredict/default.nix
+++ b/pkgs/applications/science/astronomy/gpredict/default.nix
@@ -40,5 +40,6 @@ in stdenv.mkDerivation {
     platforms = platforms.linux;
     homepage = "http://gpredict.oz9aec.net/";
     maintainers = [ maintainers.markuskowa maintainers.cmcdragonkai ];
+    mainProgram = "gpredict";
   };
 }
