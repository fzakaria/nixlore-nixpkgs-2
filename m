From: "Alwin Berger" <50980804+alwinber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] io: switch to pname
Date: Tue, 23 Feb 2021 20:36:16 +0000
Message-ID: <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
In-Reply-To: <114168@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168/commits/96876f1e9abe7967b99e0c5c571b15497be76492
X-GitHub-Login: alwinber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/io/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/io/default.nix b/pkgs/development/interpreters/io/default.nix
index 8f8377460171..48462a333bcb 100644
--- a/pkgs/development/interpreters/io/default.nix
+++ b/pkgs/development/interpreters/io/default.nix
@@ -5,7 +5,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "io-2017.09.06";
+  pname = "io";
+  version = "2017.09.06";
   src = fetchFromGitHub {
     owner = "stevedekorte";
     repo = "io";
