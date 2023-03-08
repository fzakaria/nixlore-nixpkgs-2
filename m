From: "Bob Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update 202206.nix
Date: Wed, 08 Mar 2023 21:34:48 +0000
Message-ID: <220220.patch.ae094030d0c7@nixpkgs.nixlore.dev>
In-Reply-To: <220220@nixpkgs.nixlore.dev>
References: <220220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220220/commits/ae094030d0c77808723421e8d3c754d068b1d2ce
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/202206.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202206.nix b/pkgs/development/libraries/abseil-cpp/202206.nix
index 0ae8963e7140..269c76c628bd 100644
--- a/pkgs/development/libraries/abseil-cpp/202206.nix
+++ b/pkgs/development/libraries/abseil-cpp/202206.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     rev = "refs/tags/${version}";
     hash = "sha256-Od1FZOOWEXVQsnZBwGjDIExi6LdYtomyL0STR44SsG8=";
   };
-  
+
   outputs = [ "out" "dev" ];
 
   cmakeFlags = [
