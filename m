From: "Benedikt Tissot" <benedikt.tissot@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gopass-jsonapi: remove redundant platforms
Date: Sun, 28 Feb 2021 17:28:33 +0000
Message-ID: <114682.patch.34bee7e8d8fa@nixpkgs.nixlore.dev>
In-Reply-To: <114682@nixpkgs.nixlore.dev>
References: <114682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114682/commits/34bee7e8d8fa3cf3ed0e0fb67319121158e52afb
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/jsonapi.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
index 5070cbe3f0d9..e060adbf5bcf 100644
--- a/pkgs/tools/security/gopass/jsonapi.nix
+++ b/pkgs/tools/security/gopass/jsonapi.nix
@@ -38,6 +38,5 @@ buildGoModule rec {
     homepage = "https://www.gopass.pw/";
     license = licenses.mit;
     maintainers = with maintainers; [ maxhbr ];
-    platforms = platforms.unix;
   };
 }
