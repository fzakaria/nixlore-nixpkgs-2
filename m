From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dual-function-keys: add `mainProgram`
Date: Sat, 12 Aug 2023 19:58:34 +0000
Message-ID: <248770.patch.016a90cd3732@nixpkgs.nixlore.dev>
In-Reply-To: <248770@nixpkgs.nixlore.dev>
References: <248770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248770/commits/016a90cd3732e6c7abe00dbb1c7d03d60119934e
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/inputmethods/interception-tools/dual-function-keys.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
index f8caefa6087a..34dde4dc7429 100644
--- a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
+++ b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
@@ -30,5 +30,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ svend ];
     platforms = platforms.linux;
+    mainProgram = "dual-function-keys";
   };
 }
