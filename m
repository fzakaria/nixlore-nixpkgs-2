From: "Bob Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update 202103.nix
Date: Wed, 08 Mar 2023 21:34:46 +0000
Message-ID: <220220.patch.829c028154f5@nixpkgs.nixlore.dev>
In-Reply-To: <220220@nixpkgs.nixlore.dev>
References: <220220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220220/commits/829c028154f5e870865b8ca9447baadb8b3a0e79
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/202103.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
index 63260783b6de..5805233a9a3a 100644
--- a/pkgs/development/libraries/abseil-cpp/202103.nix
+++ b/pkgs/development/libraries/abseil-cpp/202103.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-fcxPhuI2eL/fnd6nT11p8DpUNwGNaXZmd03yOiZcOT0=";
   };
-  
+
   outputs = [ "out" "dev" ];
 
   patches = [
