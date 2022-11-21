From: "Vladislav Nepogodin" <nepogodin.vlad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix build
Date: Mon, 21 Nov 2022 21:41:05 +0000
Message-ID: <202250.patch.29969fd26abe@nixpkgs.nixlore.dev>
In-Reply-To: <202250@nixpkgs.nixlore.dev>
References: <202250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202250/commits/29969fd26abe9a94d8dbf09077eb51f8a12b5c0a
X-GitHub-Login: vnepogodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ananicy-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/ananicy-cpp/default.nix b/pkgs/misc/ananicy-cpp/default.nix
index 73fdbb6e3c5a..a97a6b67ced8 100644
--- a/pkgs/misc/ananicy-cpp/default.nix
+++ b/pkgs/misc/ananicy-cpp/default.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     description = "Rewrite of ananicy in c++ for lower cpu and memory usage";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ artturin vnepogodin ];
+    maintainers = with maintainers; [ artturin ];
   };
 }
