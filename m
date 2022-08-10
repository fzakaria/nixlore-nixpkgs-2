From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] spidermonkey_*: add myself as a maintainer
Date: Wed, 10 Aug 2022 14:49:35 +0000
Message-ID: <185928.patch.2da95a701d33@nixpkgs.nixlore.dev>
In-Reply-To: <185928@nixpkgs.nixlore.dev>
References: <185928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185928/commits/2da95a701d33ff5401c4ca64b149f683f9ec1c88
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index e544ef4732c2..a469ecd14c88 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -182,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     description = "Mozilla's JavaScript engine written in C/C++";
     homepage = "https://spidermonkey.dev/";
     license = licenses.mpl20; # TODO: MPL/GPL/LGPL tri-license for 78.
-    maintainers = with maintainers; [ abbradar lostnet ];
+    maintainers = with maintainers; [ abbradar lostnet catap ];
     platforms = platforms.linux;
   };
 })
