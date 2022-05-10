From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] spidermonkey_91: remove platform restriction
Date: Tue, 10 May 2022 19:45:53 +0000
Message-ID: <172376.patch.4f9cb9fd24a5@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/4f9cb9fd24a5b4068a6875729288361341965a81
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index b78fcc39b1a8..8bcf31f98526 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -120,6 +120,6 @@ stdenv.mkDerivation rec {
     homepage = "https://spidermonkey.dev/";
     license = licenses.mpl20;
     maintainers = with maintainers; [ lostnet ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
