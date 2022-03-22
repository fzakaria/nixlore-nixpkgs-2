From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libsForQt5.qwt: cleanup metadata
Date: Tue, 22 Mar 2022 21:29:15 +0000
Message-ID: <165335.patch.47fb5151cb3f@nixpkgs.nixlore.dev>
In-Reply-To: <165335@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335/commits/47fb5151cb3f3293363b8b02eef820267da8b8a7
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qwt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qwt/default.nix b/pkgs/development/libraries/qwt/default.nix
index dbf3b1abef45..46cfc426efa4 100644
--- a/pkgs/development/libraries/qwt/default.nix
+++ b/pkgs/development/libraries/qwt/default.nix
@@ -27,6 +27,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.qwt;
     platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
-    branch = "6";
   };
 }
