From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixVersions.nix_2_9: init at 2.9.0
Date: Sun, 12 Jun 2022 08:51:39 +0000
Message-ID: <177377.patch.a95318ac8700@nixpkgs.nixlore.dev>
In-Reply-To: <177377@nixpkgs.nixlore.dev>
References: <177377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177377/commits/a95318ac8700eeefd4610775b92580cc944ed0f3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0c3fe4091d19175b178c095f3dd7cab9be9213f)
---
 pkgs/tools/package-management/nix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 9b548c053957..2c53c09f4603 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -86,6 +86,11 @@ in lib.makeExtensible (self: {
     sha256 = "sha256-zldZ4SiwkISFXxrbY/UdwooIZ3Z/I6qKxtpc3zD0T/o=";
   };
 
+  nix_2_9 = common {
+    version = "2.9.0";
+    sha256 = "sha256-W6aTsTpCTb+vXQEXDjnKqetOuJmEfSuK2CXvAMqwo74=";
+  };
+
   stable = self.nix_2_8;
 
   # remember to backport updates to the stable branch!
