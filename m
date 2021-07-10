From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/charles/default.nix
Date: Sat, 10 Jul 2021 17:06:49 +0000
Message-ID: <129863.patch.e69d32857ce5@nixpkgs.nixlore.dev>
In-Reply-To: <129863@nixpkgs.nixlore.dev>
References: <129863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129863/commits/e69d32857ce54b084e0edd6c12eea85efe32dd62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index b1d475c17a93..757f39c5b35e 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -51,7 +51,7 @@ let
         homepage = "https://www.charlesproxy.com/";
         maintainers = with maintainers; [ kalbasit ];
         license = licenses.unfree;
-        platforms = platforms.linux ++ platforms.darwin;
+        platforms = platforms.unix;
       };
     };
 
