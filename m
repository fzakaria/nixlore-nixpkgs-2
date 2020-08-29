From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustscan: set platform to platforms.all
Date: Sat, 29 Aug 2020 23:29:53 +0000
Message-ID: <96644.patch.b1fde7107de5@nixpkgs.nixlore.dev>
In-Reply-To: <96644@nixpkgs.nixlore.dev>
References: <96644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96644/commits/b1fde7107de571e8d6f5a4345309a5867b78a482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rustscan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/rustscan/default.nix b/pkgs/tools/security/rustscan/default.nix
index 2a2e8c7ec6c5..61e7a41f48ed 100644
--- a/pkgs/tools/security/rustscan/default.nix
+++ b/pkgs/tools/security/rustscan/default.nix
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage rec {
     description = "Faster Nmap Scanning with Rust";
     homepage = "https://github.com/RustScan/RustScan";
     license = licenses.gpl3Only;
+    platforms = platforms.all;
     maintainers = [ maintainers.SuperSandro2000 ];
   };
 }
