From: "Brecht Savelkoul" <brecht.savelkoul@alumni.lse.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lighttpd: add brecht as maintainer
Date: Tue, 10 Aug 2021 20:51:44 +0000
Message-ID: <133427.patch.9f5f5c0389f8@nixpkgs.nixlore.dev>
In-Reply-To: <133427@nixpkgs.nixlore.dev>
References: <133427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133427/commits/9f5f5c0389f8bf24aaf4265f37ed79a0cf1032bd
X-GitHub-Login: brechtcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/lighttpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index 98e378b2eeda..f7e82e6e49a5 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.lighttpd.net/";
     license = lib.licenses.bsd3;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = [ maintainers.bjornfor ];
+    maintainers = with maintainers; [ bjornfor brecht ];
   };
 }
