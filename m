From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin-web: add platforms
Date: Mon, 11 Apr 2022 09:09:57 +0000
Message-ID: <168253.patch.5eace722744c@nixpkgs.nixlore.dev>
In-Reply-To: <168253@nixpkgs.nixlore.dev>
References: <168253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168253/commits/5eace722744c1ebf46109b3f5534de29cd25bf05
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/web.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
index 2b3ce5a1f3df..2520f9ec470a 100644
--- a/pkgs/servers/jellyfin/web.nix
+++ b/pkgs/servers/jellyfin/web.nix
@@ -77,5 +77,6 @@ stdenv.mkDerivation rec {
     homepage = "https://jellyfin.org/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ nyanloutre minijackson purcell jojosch ];
+    platforms = nodejs.meta.platforms;
   };
 }
