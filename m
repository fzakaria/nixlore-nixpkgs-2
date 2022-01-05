From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corsmisc: mark broken, upstream no logner exists
Date: Wed, 05 Jan 2022 06:05:23 +0000
Message-ID: <153563.patch.571b871c37b5@nixpkgs.nixlore.dev>
In-Reply-To: <153563@nixpkgs.nixlore.dev>
References: <153563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153563/commits/571b871c37b580577ae72fbbe9792e02e7af58f9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/corsmisc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/corsmisc/default.nix b/pkgs/tools/security/corsmisc/default.nix
index 4c64677f3240..5268269e0df0 100644
--- a/pkgs/tools/security/corsmisc/default.nix
+++ b/pkgs/tools/security/corsmisc/default.nix
@@ -21,5 +21,8 @@ buildGoModule rec {
     homepage = "https://github.com/drsigned/corsmisc";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
+
+    # https://github.com/drsigned/corsmisc/ no longer exists
+    broken = true;
   };
 }
