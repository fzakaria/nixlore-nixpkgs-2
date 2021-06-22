From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oed: init at 6.7
Date: Tue, 22 Jun 2021 01:45:03 +0000
Message-ID: <127739.patch.4b3991e7a477@nixpkgs.nixlore.dev>
In-Reply-To: <127739@nixpkgs.nixlore.dev>
References: <127739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127739/commits/4b3991e7a47791426ee56b548c3f22c83d2578e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oed is the portable OpenBSD implementation of the classical ed editor.
---
 pkgs/applications/editors/oed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/oed/default.nix b/pkgs/applications/editors/oed/default.nix
index 1039bfc4aa74..8234f3e2664e 100644
--- a/pkgs/applications/editors/oed/default.nix
+++ b/pkgs/applications/editors/oed/default.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "ibara";
-    repo = "oed";
-    rev = "oed-${version}";
+    repo = "${pname}";
+    rev = "${pname}-${version}";
     hash = "sha256-Z8B1RIFve3UPj+9G/WJX0BNc2ynG/qtoGfoesarYGz8=";
   };
 
