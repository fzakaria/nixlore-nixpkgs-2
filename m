From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenses: fix full name of inria-icesl
Date: Thu, 21 Sep 2023 16:31:39 +0000
Message-ID: <256533.patch.5a8e00822d18@nixpkgs.nixlore.dev>
In-Reply-To: <256533@nixpkgs.nixlore.dev>
References: <256533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256533/commits/5a8e00822d18f8ee3311414cadb86fa98bf5606a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f02691965e41d4fc948112d97e0167d559d99fc)
---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index e63bfbc7d9db..8fc4e9574357 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -568,7 +568,7 @@ in mkLicense lset) ({
   };
 
   inria-icesl = {
-    fullName = "INRIA Non-Commercial License Agreement for IceSL";
+    fullName = "End User License Agreement for IceSL Software";
     url      = "https://icesl.loria.fr/assets/pdf/EULA_IceSL_binary.pdf";
     free     = false;
   };
