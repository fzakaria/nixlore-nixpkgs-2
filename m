From: "Dave Aitken" <dave.aitken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcpflow: broaden platforms
Date: Fri, 13 Jan 2023 10:55:29 +0000
Message-ID: <210513.patch.317f537c961d@nixpkgs.nixlore.dev>
In-Reply-To: <210513@nixpkgs.nixlore.dev>
References: <210513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210513/commits/317f537c961d00cece1d351404187f0a17195ef7
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tcpflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tcpflow/default.nix b/pkgs/tools/networking/tcpflow/default.nix
index cc923c0daf65..bf483959331c 100644
--- a/pkgs/tools/networking/tcpflow/default.nix
+++ b/pkgs/tools/networking/tcpflow/default.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     license     = licenses.gpl3;
     maintainers = with maintainers; [ raskin obadz ];
-    platforms   = platforms.linux;
+    platforms   = platforms.linux ++ [ "aarch64-darwin" ];
   };
 }
