From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Fix whitespace
Date: Thu, 31 Aug 2023 19:32:04 +0000
Message-ID: <252627.patch.b5088e151c2a@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627/commits/b5088e151c2a74e5dc8821469e1dd40f621d0486
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/dorion/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
index efb429e591974..e9f9338d0517a 100644
--- a/pkgs/applications/networking/instant-messengers/dorion/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dorion/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   unpackCmd = ''
     dpkg-deb -x $curSrc source
   '';
-  
+
   runtimeDependencies = [
     glib-networking
     libappindicator
