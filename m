From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yandex-browser: changed pname
Date: Fri, 02 Jul 2021 05:41:01 +0000
Message-ID: <128940.patch.ef4f2e6f433e@nixpkgs.nixlore.dev>
In-Reply-To: <128940@nixpkgs.nixlore.dev>
References: <128940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128940/commits/ef4f2e6f433e0c3b5c53e861299bd5646a94f945
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/yandex-browser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 5f06c1f03a47..fa02239277c6 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -53,7 +53,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  pname = "yandex-browser-beta";
+  pname = "yandex-browser";
   version = "21.5.3.753-1";
 
   src = fetchurl {
