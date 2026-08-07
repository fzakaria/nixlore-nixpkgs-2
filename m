From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] linux_5_15.rtw89: fix version date
Date: Fri, 07 Aug 2026 01:27:26 +0000
Message-ID: <550063.patch.242c8cd6c1e8@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/242c8cd6c1e85586e3f0c9aa27cd96db8540f43d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lwfinger/rtw89/commit/e834edfe8bee6e27e31c2f783817a9c13ff45665 was made at 2022-12-10
---
 pkgs/os-specific/linux/rtw89/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtw89/default.nix b/pkgs/os-specific/linux/rtw89/default.nix
index bf01f27a15ba..6ae59e4b07cd 100644
--- a/pkgs/os-specific/linux/rtw89/default.nix
+++ b/pkgs/os-specific/linux/rtw89/default.nix
@@ -11,7 +11,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw89";
-  version = "unstable-2022-12-18";
+  version = "unstable-2022-12-10";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
