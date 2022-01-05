From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bypass403: mark broken, upstream no longer exists
Date: Wed, 05 Jan 2022 06:08:54 +0000
Message-ID: <153565.patch.e8f5af7cec7d@nixpkgs.nixlore.dev>
In-Reply-To: <153565@nixpkgs.nixlore.dev>
References: <153565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153565/commits/e8f5af7cec7d35f559024c9209cc7a547d8c934b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bypass403/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/bypass403/default.nix b/pkgs/tools/security/bypass403/default.nix
index 5bf40766883a..3d1569cf5577 100644
--- a/pkgs/tools/security/bypass403/default.nix
+++ b/pkgs/tools/security/bypass403/default.nix
@@ -21,5 +21,8 @@ buildGoModule rec {
     homepage = "https://github.com/drsigned/bypass403";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
+
+    # https://github.com/drsigned/bypass403 no longer exists
+    broken = true;
   };
 }
