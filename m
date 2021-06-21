From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/oed/default.nix
Date: Mon, 21 Jun 2021 15:55:46 +0000
Message-ID: <127690.patch.8723ad90ebda@nixpkgs.nixlore.dev>
In-Reply-To: <127690@nixpkgs.nixlore.dev>
References: <127690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127690/commits/8723ad90ebda821aa92a6dcd1b9172ce0427ec03
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/oed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/oed/default.nix b/pkgs/applications/editors/oed/default.nix
index 8234f3e2664e..1039bfc4aa74 100644
--- a/pkgs/applications/editors/oed/default.nix
+++ b/pkgs/applications/editors/oed/default.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "ibara";
-    repo = "${pname}";
-    rev = "${pname}-${version}";
+    repo = "oed";
+    rev = "oed-${version}";
     hash = "sha256-Z8B1RIFve3UPj+9G/WJX0BNc2ynG/qtoGfoesarYGz8=";
   };
 
