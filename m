From: "Joe Doyle" <joethedoyle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkp224o: fix typo in amd64-64-24k version
Date: Thu, 18 Aug 2022 01:05:56 +0000
Message-ID: <187199.patch.9932fab7c0d0@nixpkgs.nixlore.dev>
In-Reply-To: <187199@nixpkgs.nixlore.dev>
References: <187199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187199/commits/9932fab7c0d03acd5f46fbdf4bea7d774326a299
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mkp224o/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/mkp224o/default.nix b/pkgs/tools/security/mkp224o/default.nix
index 4b9beecb3541..dbe60b4a516e 100644
--- a/pkgs/tools/security/mkp224o/default.nix
+++ b/pkgs/tools/security/mkp224o/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
         { suffix = "donna-sse2";    configureFlags = ["--enable-donna-sse2"]; }
       ] ++ lib.optionals (!stdenv.isDarwin && stdenv.isx86_64) [
         { suffix = "amd64-51-30k";  configureFlags = ["--enable-amd64-51-30k"]; }
-        { suffix = "amd64-64-20k";  configureFlags = ["--enable-amd64-64-24k"]; }
+        { suffix = "amd64-64-24k";  configureFlags = ["--enable-amd64-64-24k"]; }
       ];
     in
       lib.concatMapStrings ({suffix, configureFlags}: ''
