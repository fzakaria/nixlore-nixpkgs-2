From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin: add atila as maintainer
Date: Mon, 15 Aug 2022 21:22:12 +0000
Message-ID: <186852.patch.0946b325e059@nixpkgs.nixlore.dev>
In-Reply-To: <186852@nixpkgs.nixlore.dev>
References: <186852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186852/commits/0946b325e059e816b04329d386cda4bbcb34f198
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index 69f5ba63e8ed..9f29f14e795f 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -78,7 +78,7 @@ buildDotnetModule rec {
     homepage = "https://jellyfin.org/";
     # https://github.com/jellyfin/jellyfin/issues/610#issuecomment-537625510
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ nyanloutre minijackson purcell jojosch ];
+    maintainers = with maintainers; [ nyanloutre minijackson purcell jojosch atila ];
     platforms = dotnet-runtime.meta.platforms;
   };
 }
