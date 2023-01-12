From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] augeas: add meta.changelog
Date: Thu, 12 Jan 2023 00:52:53 +0000
Message-ID: <210285.patch.b841fce017f9@nixpkgs.nixlore.dev>
In-Reply-To: <210285@nixpkgs.nixlore.dev>
References: <210285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210285/commits/b841fce017f94959ba859c19b9e6cb0b02e5c47d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c244ca9c9556af1856895175bc05463c3761a51b)
---
 pkgs/tools/system/augeas/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
index b8991634c0d5..d026ce05a77c 100644
--- a/pkgs/tools/system/augeas/default.nix
+++ b/pkgs/tools/system/augeas/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
     description = "Configuration editing tool";
     license = licenses.lgpl21Only;
     homepage = "https://augeas.net/";
+    changelog = "https://augeas.net/news.html";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.unix;
   };
