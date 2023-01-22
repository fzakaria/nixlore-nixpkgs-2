From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] augeas: add meta.changelog
Date: Sun, 22 Jan 2023 18:26:31 +0000
Message-ID: <212149.patch.bb4df5b50e2f@nixpkgs.nixlore.dev>
In-Reply-To: <212149@nixpkgs.nixlore.dev>
References: <212149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212149/commits/bb4df5b50e2f18e5f3c47567f6ea4e8a0b3cae3b
X-GitHub-Login: shashurup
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
