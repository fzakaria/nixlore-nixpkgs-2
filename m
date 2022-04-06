From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] update hash format
Date: Wed, 06 Apr 2022 08:25:33 +0000
Message-ID: <167497.patch.fd3292cafc31@nixpkgs.nixlore.dev>
In-Reply-To: <167497@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497/commits/fd3292cafc3135e42e888fd87467dc92c7d1a7e5
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/backup/sigtop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
index 896c6c92894d..010f2a82b032 100644
--- a/pkgs/tools/backup/sigtop/default.nix
+++ b/pkgs/tools/backup/sigtop/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     repo = "sigtop";
     # `portable` branch
     rev = "945c5844d25e2b130809334cbc8f3fa1cd85aaf9";
-    sha256 = "1gmxyjx7kbr2n33aq84ipa2pfhrdw7v7ggz01qd54nqyvp8hdbzs";
+    sha256 = "sha256-6Ifs8fsNpE3AstNt3Elyy908sQ4JzE1H8DbUeWhGnLE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
