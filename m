From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-qldb-shell: fix passthru.tests by specifying mainProgram
Date: Fri, 25 Feb 2022 20:38:25 +0000
Message-ID: <161881.patch.5611ddcd6566@nixpkgs.nixlore.dev>
In-Reply-To: <161881@nixpkgs.nixlore.dev>
References: <161881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161881/commits/5611ddcd65667809865977b970502a80e1bb4992
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/amazon-qldb-shell/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
index 06fc4d2e90ea..b868bc20086f 100644
--- a/pkgs/development/tools/amazon-qldb-shell/default.nix
+++ b/pkgs/development/tools/amazon-qldb-shell/default.nix
@@ -34,6 +34,7 @@ let
       homepage = "https://github.com/awslabs/amazon-qldb-shell";
       license = licenses.asl20;
       maintainers = [ maintainers.terlar ];
+      mainProgram = "qldb";
     };
   };
 in
