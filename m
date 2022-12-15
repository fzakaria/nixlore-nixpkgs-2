From: "SolidRhino" <SolidRhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _1password: 2.9.1 -> 2.10.0
Date: Thu, 15 Dec 2022 10:39:37 +0000
Message-ID: <206223.patch.2411f06cfa98@nixpkgs.nixlore.dev>
In-Reply-To: <206223@nixpkgs.nixlore.dev>
References: <206223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206223/commits/2411f06cfa988d01bc70d13b193771a154d9f6a5
X-GitHub-Login: SolidRhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 5498651cfe80..9a988eb45078 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -12,12 +12,12 @@ let
     if extension == "zip" then fetchzip args else fetchurl args;
 
   pname = "1password-cli";
-  version = "2.9.1";
+  version = "2.10.0";
   sources = rec {
-    aarch64-linux = fetch "linux_arm64" "sha256-sFh3jIGknR7RA3/pckvBkFvVoxYfXqYuyUJuc/AfecU=" "zip";
-    i686-linux = fetch "linux_386" "sha256-JbBjAdGRtpwkk1svoyNw22BGbslwD8ZuNJRihUoFMP4=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-yUo8LhT9iTl1z5+Cs9/E/YPMrnnimhFK9A1b1og0TSA=" "zip";
-    aarch64-darwin = fetch "apple_universal" "sha256-IFaLcMXOLc0oZIWVOaDuyUmUxJc+Keeg77RR/SlCGxI=" "pkg";
+    aarch64-linux = fetch "linux_arm64" "sha256-WPkKfX6zkr/3NWNuzmvYheVv9Ph7wXIMZZAkj2WPoPw=" "zip";
+    i686-linux = fetch "linux_386" "sha256-LNAc74iC38NE75AZ6d6uc8HZTecjqRC6c+0xoGhx6nE=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-RWuv0cJQ7GQzAj5x/+iRuCHvi3o6X3FZpqXg6ojmGQw=" "zip";
+    aarch64-darwin = fetch "apple_universal" "sha256-697MHQCAeRsLhcZ48O92HQhE2h9nz/dmYTVMq24Reoo=" "pkg";
     x86_64-darwin = aarch64-darwin;
   };
   platforms = builtins.attrNames sources;
