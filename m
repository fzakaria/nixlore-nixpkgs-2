From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] garage: mark 0.7.3 as EOL
Date: Sat, 15 Oct 2022 20:43:01 +0000
Message-ID: <196195.patch.e6597c8ac5de@nixpkgs.nixlore.dev>
In-Reply-To: <196195@nixpkgs.nixlore.dev>
References: <196195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196195/commits/e6597c8ac5dea22baa2151b1fc7cef861c89b875
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/garage/default.nix            | 1 -
 pkgs/tools/filesystems/garage/default.nix | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/garage/default.nix b/nixos/tests/garage/default.nix
index 5c9159276ace..4c38ea1bc898 100644
--- a/nixos/tests/garage/default.nix
+++ b/nixos/tests/garage/default.nix
@@ -49,6 +49,5 @@ in
   })
   {}
   [
-    "0_7_3"
     "0_8_0"
   ]
diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 63ac77057d4a..8b6efd7f112b 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -74,6 +74,7 @@ in
       version = "0.7.3";
       sha256 = "sha256-WDhe2L+NalMoIy2rhfmv8KCNDMkcqBC9ezEKKocihJg=";
       cargoSha256 = "sha256-5m4c8/upBYN8nuysDhGKEnNVJjEGC+yLrraicrAQOfI=";
+      eol = true; # Confirmed with upstream maintainers over Matrix.
     };
 
     garage_0_7 = garage_0_7_3;
