From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] linuxPackages.gvusb2: fix repo name
Date: Sat, 16 Jan 2021 19:08:37 +0000
Message-ID: <109560.patch.657b7b899f5b@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/657b7b899f5bcd8bd5fa3416219826706337cbd4
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gvusb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
index 14186fe92388..af17c1ac2ce7 100644
--- a/pkgs/os-specific/linux/gvusb2/default.nix
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -8,7 +8,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "Isaac-Lozano";
-    repo = pname;
+    repo = "GV-USB2-Driver";
     rev = "811fb0f6ee4ef62e0e346a293bb5e3b61ad10b7d";
     sha256 = "0sxspwizcpd6a63awnd6czxylp48rw3h22mf8hf0gh514gklyy5a";
   };
