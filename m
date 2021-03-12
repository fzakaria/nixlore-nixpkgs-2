From: "Eric Bailey" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] m-cli: remove maintainer
Date: Fri, 12 Mar 2021 19:00:57 +0000
Message-ID: <116085.patch.9628427a858e@nixpkgs.nixlore.dev>
In-Reply-To: <116085@nixpkgs.nixlore.dev>
References: <116085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116085/commits/9628427a858e2e568ebd78a5dbf4d9b3173ca319
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/m-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/m-cli/default.nix b/pkgs/os-specific/darwin/m-cli/default.nix
index b69849d82453..f19f5a0275bc 100644
--- a/pkgs/os-specific/darwin/m-cli/default.nix
+++ b/pkgs/os-specific/darwin/m-cli/default.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
 
     platforms = platforms.darwin;
-    maintainers = with maintainers; [ yurrriq ];
+    maintainers = with maintainers; [];
   };
 }
