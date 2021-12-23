From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sagetex: etc
Date: Thu, 23 Dec 2021 09:53:43 +0000
Message-ID: <151876.patch.fc475fa80242@nixpkgs.nixlore.dev>
In-Reply-To: <151876@nixpkgs.nixlore.dev>
References: <151876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151876/commits/fc475fa802422fe4415c24b470d65308acb50dfd
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting.

Co-authored-by: legendofmiracles <30902201+legendofmiracles@users.noreply.github.com>
---
 pkgs/misc/sagetex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
index 02e60e46bbe5..09064c2e74e3 100644
--- a/pkgs/misc/sagetex/default.nix
+++ b/pkgs/misc/sagetex/default.nix
@@ -5,8 +5,8 @@
 }:
 
 stdenv.mkDerivation rec {
+  pname = "sagetex"; 
   version = "3.6";
-  pname = "sagetex";
   passthru.tlType = "run";
 
   src = fetchFromGitHub {
