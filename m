From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitwarden_rs-vault: add mic92 as maintainer
Date: Tue, 09 Feb 2021 06:53:55 +0000
Message-ID: <112471.patch.e8c9be0426e0@nixpkgs.nixlore.dev>
In-Reply-To: <112471@nixpkgs.nixlore.dev>
References: <112471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112471/commits/e8c9be0426e055dfa05637bbd36cad4e668efc07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitwarden_rs/vault.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bitwarden_rs/vault.nix b/pkgs/tools/security/bitwarden_rs/vault.nix
index 219005c57da6..2ae9139c46f3 100644
--- a/pkgs/tools/security/bitwarden_rs/vault.nix
+++ b/pkgs/tools/security/bitwarden_rs/vault.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dani-garcia/bw_web_builds";
     platforms = platforms.all;
     license = licenses.gpl3;
-    maintainers = with maintainers; [ msteen ];
+    maintainers = with maintainers; [ msteen mic92 ];
   };
 }
