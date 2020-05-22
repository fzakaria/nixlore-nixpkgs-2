From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/networking/fastd/default.nix
Date: Fri, 22 May 2020 20:45:27 +0000
Message-ID: <88630.patch.e816880c8fec@nixpkgs.nixlore.dev>
In-Reply-To: <88630@nixpkgs.nixlore.dev>
References: <88630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88630/commits/e816880c8fec81327f73887cd91fa55f134db4bc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/tools/networking/fastd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/fastd/default.nix b/pkgs/tools/networking/fastd/default.nix
index e52fb226b28d..8c9a877b8f1e 100644
--- a/pkgs/tools/networking/fastd/default.nix
+++ b/pkgs/tools/networking/fastd/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner  = "Neoraider";
     repo = "fastd";
-    rev = "refs/tags/v${version}";
+    rev = "v${version}";
     sha256 = "1h3whjvy2n2cyvbkbg4y1z9vlrn790spzbdhj4glwp93xcykhz5i";
   };
 
