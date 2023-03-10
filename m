From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bctoolbox: 5.2.16 -> 5.2.30
Date: Fri, 10 Mar 2023 03:19:31 +0000
Message-ID: <220424.patch.c11987357482@nixpkgs.nixlore.dev>
In-Reply-To: <220424@nixpkgs.nixlore.dev>
References: <220424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220424/commits/c119873574826f4764cf5e46e88f7890c1f1fbd8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "update" doesn't contain any changes. Just the version number
changed, probably to stay inline with the other libraries of the
ecosystem.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/libraries/bctoolbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/bctoolbox/default.nix b/pkgs/development/libraries/bctoolbox/default.nix
index 97072fc4ad33..b01555fc7371 100644
--- a/pkgs/development/libraries/bctoolbox/default.nix
+++ b/pkgs/development/libraries/bctoolbox/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "bctoolbox";
-  version = "5.2.16";
+  version = "5.2.30";
 
   nativeBuildInputs = [
     cmake
