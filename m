From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] age: add meta.mainProgram
Date: Sat, 12 Aug 2023 18:29:24 +0000
Message-ID: <248750.patch.4d78ae64bacb@nixpkgs.nixlore.dev>
In-Reply-To: <248750@nixpkgs.nixlore.dev>
References: <248750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248750/commits/4d78ae64bacb354dd78f51655179fee5f17c4e58
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/age/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
index 588285973e47..05c682d865ae 100644
--- a/pkgs/tools/security/age/default.nix
+++ b/pkgs/tools/security/age/default.nix
@@ -57,6 +57,7 @@ buildGoModule rec {
     homepage = "https://age-encryption.org/";
     description = "Modern encryption tool with small explicit keys";
     license = licenses.bsd3;
+    mainProgram = "age";
     maintainers = with maintainers; [ tazjin ];
   };
 }
