From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] fixup! atl: init at 2.2.1
Date: Sat, 07 May 2022 09:38:59 +0000
Message-ID: <171934.patch.6999d90bb167@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/6999d90bb167e6e4e5a6ee38874b1393e45b2830
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/atl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/atl/default.nix b/pkgs/development/libraries/atl/default.nix
index 040d628f2583..52bc576739e4 100644
--- a/pkgs/development/libraries/atl/default.nix
+++ b/pkgs/development/libraries/atl/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "kbFyO4nl8v4vW8pmbdfrXWHbw7ZYhaXj46svhGU8LYg=";
   };
 
+  nativeBuildInputs = [
+    cmake
+  ];
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
 
