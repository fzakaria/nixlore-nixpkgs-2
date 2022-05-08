From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mongodb: 5.0.8 -> 5.0.9
Date: Sun, 08 May 2022 01:12:01 +0000
Message-ID: <172009.patch.7ee6886a3fef@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009/commits/7ee6886a3fefd40264b44601dab666cd2588a48b
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/v5_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/v5_0.nix b/pkgs/servers/nosql/mongodb/v5_0.nix
index a1a2c311d07a..1680a55acf98 100644
--- a/pkgs/servers/nosql/mongodb/v5_0.nix
+++ b/pkgs/servers/nosql/mongodb/v5_0.nix
@@ -6,8 +6,8 @@ let
   };
   variants = if stdenv.isLinux then
     {
-      version = "5.0.8";
-      sha256 = "sha256-ku8ZQ4VZfwSbymBNT/aG9jAn5JSEMdWJzsXNYDKGRZE=";
+      version = "5.0.9";
+      sha256 = "sha256-eRTcEptFgC8LWCDs3TkvCFBp2dCC981/uQf66P8hvdo=";
     }
   else
     {
