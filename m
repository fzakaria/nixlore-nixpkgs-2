From: "Bob Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update 202111.nix
Date: Wed, 08 Mar 2023 21:34:47 +0000
Message-ID: <220220.patch.5453de91a09d@nixpkgs.nixlore.dev>
In-Reply-To: <220220@nixpkgs.nixlore.dev>
References: <220220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220220/commits/5453de91a09d7a70766ba8009bd8c3f03a766cf5
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/202111.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202111.nix b/pkgs/development/libraries/abseil-cpp/202111.nix
index db11c96a92c5..f4936059761c 100644
--- a/pkgs/development/libraries/abseil-cpp/202111.nix
+++ b/pkgs/development/libraries/abseil-cpp/202111.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-sSXT6D4JSrk3dA7kVaxfKkzOMBpqXQb0WbMYWG+nGwk=";
   };
-  
+
   outputs = [ "out" "dev" ];
 
   cmakeFlags = [
