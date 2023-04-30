From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvisio: add nickcao to maintainers
Date: Sun, 30 Apr 2023 07:30:42 +0000
Message-ID: <229072.patch.6fd16207940d@nixpkgs.nixlore.dev>
In-Reply-To: <229072@nixpkgs.nixlore.dev>
References: <229072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229072/commits/6fd16207940d7a6cc2621f172b5b21e7617c0d2a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvisio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libvisio/default.nix b/pkgs/development/libraries/libvisio/default.nix
index cbba13f672e7..b9856e90edc9 100644
--- a/pkgs/development/libraries/libvisio/default.nix
+++ b/pkgs/development/libraries/libvisio/default.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation rec {
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libvisio";
     license = licenses.mpl20;
     platforms = platforms.unix;
+    maintainers = with maintainers; [ nickcao ];
   };
 }
