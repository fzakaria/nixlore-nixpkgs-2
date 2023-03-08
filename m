From: "Bob Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update 202103.nix
Date: Wed, 08 Mar 2023 21:34:45 +0000
Message-ID: <220220.patch.66e9c5b2aa06@nixpkgs.nixlore.dev>
In-Reply-To: <220220@nixpkgs.nixlore.dev>
References: <220220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220220/commits/66e9c5b2aa063e9a9f8f9bedd11ae7dcfdadb1a2
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/202103.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
index 1c75853f5220..63260783b6de 100644
--- a/pkgs/development/libraries/abseil-cpp/202103.nix
+++ b/pkgs/development/libraries/abseil-cpp/202103.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-fcxPhuI2eL/fnd6nT11p8DpUNwGNaXZmd03yOiZcOT0=";
   };
+  
+  outputs = [ "out" "dev" ];
 
   patches = [
     # Use CMAKE_INSTALL_FULL_{LIBDIR,INCLUDEDIR}
