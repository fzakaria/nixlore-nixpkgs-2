From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] demoit: remove goPackagePath
Date: Sun, 20 Dec 2020 11:29:57 +0000
Message-ID: <107249.patch.a8b883b04c79@nixpkgs.nixlore.dev>
In-Reply-To: <107249@nixpkgs.nixlore.dev>
References: <107249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107249/commits/a8b883b04c791b2840f18b5256c7a4b3e8160eec
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/demoit/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
index 675792da6803..9a78d5c7c18e 100644
--- a/pkgs/servers/demoit/default.nix
+++ b/pkgs/servers/demoit/default.nix
@@ -6,7 +6,6 @@
 buildGoModule {
   pname = "demoit";
   version = "unstable-2020-06-11";
-  goPackagePath = "github.com/dgageot/demoit";
 
   src = fetchFromGitHub {
     owner = "dgageot";
