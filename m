From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl-compositor: fix pname conflict with owl
Date: Mon, 24 Apr 2023 13:42:43 +0000
Message-ID: <227955.patch.4a2cbfd0e520@nixpkgs.nixlore.dev>
In-Reply-To: <227955@nixpkgs.nixlore.dev>
References: <227955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227955/commits/4a2cbfd0e52059b79ff128ddad0fdc741aa0d030
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/owl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/owl/default.nix b/pkgs/applications/window-managers/owl/default.nix
index ac42c38e7aaa..fa9ea8e8b6a1 100644
--- a/pkgs/applications/window-managers/owl/default.nix
+++ b/pkgs/applications/window-managers/owl/default.nix
@@ -15,7 +15,7 @@ let
   mkDerivation = if stdenv.isDarwin then stdenv.mkDerivation else gnustep.gsmakeDerivation;
 in
 mkDerivation {
-  pname = "owl";
+  pname = "owl-compositor";
   version = "unstable-2021-11-10";
 
   src = fetchFromGitHub {
