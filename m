From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: 3.4.7 -> 3.4.15
Date: Tue, 15 Sep 2026 07:57:00 +0000
Message-ID: <563502.patch.f916769bf32d@nixpkgs.nixlore.dev>
In-Reply-To: <563502@nixpkgs.nixlore.dev>
References: <563502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563502/commits/f916769bf32db9e65cd89561a41a5d37fa958860
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index fa55d24c0261..5b1356aa2e7e 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "notesnook";
-  version = "3.4.7";
+  version = "3.4.15";
 
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
@@ -26,9 +26,9 @@ let
     url = "https://github.com/streetwriters/notesnook/releases/download/v${version}/notesnook_${suffix}";
     hash =
       {
-        x86_64-linux = "sha256-NwNfhTufJ25wqdZuRXV73aVOHjdqGPQ4jZdMXaW+3vM=";
-        aarch64-linux = "sha256-dAjLOiWvozJoz8O/feKrM4/qE9XS83INA4IC4gWZtg0=";
-        aarch64-darwin = "sha256-aZFiaWA8tr1Nuule/qKTr1hUuQ/9gTs2AJqrojAFeDQ=";
+        x86_64-linux = "sha256-Fop8Ae41HiZSqTPMqCoXtd8zw7cLqAzEZphPKXcCAsc=";
+        aarch64-linux = "sha256-SavYWZk0DZdw3oel+pEehpZu2OSqQuB1tfFD8qMmDT4=";
+        aarch64-darwin = "sha256-h8K8hs2+GSYYKW+jESdVC/0J0pckpHZPk6D3OLk5dTU=";
       }
       .${system} or throwSystem;
   };
