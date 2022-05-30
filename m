From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] rstudio: mark broken
Date: Mon, 30 May 2022 20:41:04 +0000
Message-ID: <175520.patch.8c4648700077@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/8c4648700077021192c0aac02b5fecefd56bf0b1
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 665a7ebcbfbf..137b25262ba2 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -202,7 +202,7 @@ in
     '';
 
     meta = with lib; {
-      broken = (stdenv.isLinux && stdenv.isAarch64);
+      broken = true;
       inherit description;
       homepage = "https://www.rstudio.com/";
       license = licenses.agpl3Only;
