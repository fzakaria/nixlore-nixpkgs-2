From: =?utf-8?q?F=C3=A1bio_Mendes?= <fabiomendesilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Need update version
Date: Sun, 28 Aug 2022 06:43:42 +0000
Message-ID: <188565.patch.581ce2fd7991@nixpkgs.nixlore.dev>
In-Reply-To: <188565@nixpkgs.nixlore.dev>
References: <188565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188565/commits/581ce2fd79912330c46e304fa3b28a2a0776aab7
X-GitHub-Login: mendsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to find correct sha256 for "fromFetchGitHub" command?
---
 pkgs/applications/editors/tiled/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index 7be6d4897109..5d7eaa0acad0 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -3,7 +3,7 @@
 
 mkDerivation rec {
   pname = "tiled";
-  version = "1.8.4";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "bjorn";
