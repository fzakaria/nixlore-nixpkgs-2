From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/os-specific/linux/pcm/default.nix
Date: Tue, 02 Nov 2021 01:15:04 +0000
Message-ID: <144175.patch.0688e6893e43@nixpkgs.nixlore.dev>
In-Reply-To: <144175@nixpkgs.nixlore.dev>
References: <144175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144175/commits/0688e6893e436987419fe4e6eaea31a3529e3448
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pcm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/pcm/default.nix b/pkgs/os-specific/linux/pcm/default.nix
index 06c34b9eb2af..a7b26fb6d711 100644
--- a/pkgs/os-specific/linux/pcm/default.nix
+++ b/pkgs/os-specific/linux/pcm/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  version = "202110";
   pname = "pcm";
+  version = "202110";
 
   src = fetchFromGitHub {
     owner = "opcm";
