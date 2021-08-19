From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/tools/dyff/default.nix
Date: Thu, 19 Aug 2021 08:16:53 +0000
Message-ID: <134772.patch.a2027edd2033@nixpkgs.nixlore.dev>
In-Reply-To: <134772@nixpkgs.nixlore.dev>
References: <134772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134772/commits/a2027edd20339abdf9d68d3a8f2ede82028189db
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/dyff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
index 4d2d03a68611..c51e5738b9ee 100644
--- a/pkgs/development/tools/dyff/default.nix
+++ b/pkgs/development/tools/dyff/default.nix
@@ -1,9 +1,9 @@
 { lib, buildGoModule, fetchFromGitHub}:
 
 buildGoModule rec {
-
   pname = "dyff";
   version = "1.4.3";
+
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "dyff";
