From: "magnouvean" <c6af1d08-d039-472f-b890-6eaf2e96e961@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ferdium: removed unused buildEnv argument
Date: Thu, 19 May 2022 07:58:10 +0000
Message-ID: <173582.patch.969c75bebd59@nixpkgs.nixlore.dev>
In-Reply-To: <173582@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582/commits/969c75bebd5993dda387f83aa177568a56a9922f
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/ferdium/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 77d24cb39430..cbc87fc5ac92 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkFranzDerivation, fetchurl, xorg, buildEnv }:
+{ lib, mkFranzDerivation, fetchurl, xorg }:
 
 mkFranzDerivation rec {
   pname = "ferdium";
