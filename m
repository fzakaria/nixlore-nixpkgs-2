From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/admin/gixy/default.nix
Date: Fri, 04 Jun 2021 17:57:07 +0000
Message-ID: <125713.patch.5c6874adbd70@nixpkgs.nixlore.dev>
In-Reply-To: <125713@nixpkgs.nixlore.dev>
References: <125713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125713/commits/5c6874adbd701f3e5331305848eac4ac4a8ac5ba
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/gixy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
index 4569ba9a25ed..1711792ab2bc 100644
--- a/pkgs/tools/admin/gixy/default.nix
+++ b/pkgs/tools/admin/gixy/default.nix
@@ -38,6 +38,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/yandex/gixy";
     license = licenses.mpl20;
     maintainers = [ maintainers.willibutz ];
-    platforms = with platforms; linux ++ darwin;
+    platforms = platforms.unix;
   };
 }
