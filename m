From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] platformio: unmark as broken on aarch64-linux
Date: Tue, 01 Nov 2022 18:56:07 +0000
Message-ID: <199027.patch.6a01d889b387@nixpkgs.nixlore.dev>
In-Reply-To: <199027@nixpkgs.nixlore.dev>
References: <199027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199027/commits/6a01d889b387d2b0212c1d2ccb14a8b2724f1eaa
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index d553477babba..bcbcbdcb2cac 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -148,6 +148,5 @@ with python3.pkgs; buildPythonApplication rec {
     homepage = "https://platformio.org";
     license = licenses.asl20;
     maintainers = with maintainers; [ mog makefu ];
-    broken = stdenv.isAarch64;
   };
 }
