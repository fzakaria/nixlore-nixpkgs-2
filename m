From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smlnj: add marsam to maintainers
Date: Sun, 29 May 2022 14:48:32 +0000
Message-ID: <175304.patch.5ec66ff5739b@nixpkgs.nixlore.dev>
In-Reply-To: <175304@nixpkgs.nixlore.dev>
References: <175304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175304/commits/5ec66ff5739b1591cf0a6519781ef519e364fec4
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/smlnj/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 0579cd41d66e..c3ef8476d90e 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -91,7 +91,7 @@ in stdenv.mkDerivation {
     changelog   = "https://smlnj.org/dist/working/${version}/HISTORY.html";
     license     = licenses.bsd3;
     platforms   = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
-    maintainers = with maintainers; [ thoughtpolice ];
+    maintainers = with maintainers; [ thoughtpolice marsam ];
     mainProgram = "sml";
   };
 }
