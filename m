From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kcgi: add changelog
Date: Sun, 07 May 2023 21:09:48 +0000
Message-ID: <230577.patch.4cbf1499d992@nixpkgs.nixlore.dev>
In-Reply-To: <230577@nixpkgs.nixlore.dev>
References: <230577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230577/commits/4cbf1499d99251562b7b1adf34a2197a2d4c4bef
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/kcgi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/kcgi/default.nix b/pkgs/development/web/kcgi/default.nix
index 9f864b30aa28..7864ef60d716 100644
--- a/pkgs/development/web/kcgi/default.nix
+++ b/pkgs/development/web/kcgi/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     homepage = "https://kristaps.bsd.lv/kcgi";
     description = "Minimal CGI and FastCGI library for C/C++";
     license = licenses.isc;
+    changelog = "https://kristaps.bsd.lv/kcgi/archive.html";
     platforms = platforms.all;
     maintainers = [ maintainers.leenaars ];
     mainProgram = "kfcgi";
