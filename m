From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelldap: build on darwin
Date: Fri, 29 Sep 2023 18:27:31 +0000
Message-ID: <258079.patch.f3daa81cfbe3@nixpkgs.nixlore.dev>
In-Reply-To: <258079@nixpkgs.nixlore.dev>
References: <258079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258079/commits/f3daa81cfbe3c45017a47d8d20e0e5af3dd24dfa
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/shelldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
index 4bf0721ff24e..b383c9692a9c 100644
--- a/pkgs/tools/misc/shelldap/default.nix
+++ b/pkgs/tools/misc/shelldap/default.nix
@@ -47,6 +47,6 @@ perlPackages.buildPerlPackage rec {
     changelog = "https://github.com/mahlonsmith/shelldap/blob/v${version}/CHANGELOG";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ clerie tobiasBora ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
