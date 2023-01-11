From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errbot: using slixmpp
Date: Wed, 11 Jan 2023 19:53:22 +0000
Message-ID: <210245.patch.585bf34aef41@nixpkgs.nixlore.dev>
In-Reply-To: <210245@nixpkgs.nixlore.dev>
References: <210245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210245/commits/585bf34aef41111a62427d83f4e9efb4a18c45ae
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

errbot is using slixmpp instead of sleekxmpp since v6.1.5
---
 pkgs/applications/networking/errbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/errbot/default.nix b/pkgs/applications/networking/errbot/default.nix
index 032238d399d1..db21119d1eba 100644
--- a/pkgs/applications/networking/errbot/default.nix
+++ b/pkgs/applications/networking/errbot/default.nix
@@ -39,7 +39,7 @@ in python3.pkgs.buildPythonApplication rec {
     pyopenssl
     requests
     slackclient
-    sleekxmpp
+    slixmpp
     telegram
     webtest
   ];
