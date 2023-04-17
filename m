From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yed: 3.22 -> 3.23.1 3.22 src 404s again
Date: Mon, 17 Apr 2023 13:07:01 +0000
Message-ID: <226641.patch.45c1aabe9472@nixpkgs.nixlore.dev>
In-Reply-To: <226641@nixpkgs.nixlore.dev>
References: <226641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226641/commits/45c1aabe9472a2570b07496bdc82868ec958785c
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/yed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/yed/default.nix b/pkgs/applications/graphics/yed/default.nix
index b1d96f2d1f42..7810ea3213d8 100644
--- a/pkgs/applications/graphics/yed/default.nix
+++ b/pkgs/applications/graphics/yed/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yEd";
-  version = "3.22";
+  version = "3.23.1";
 
   src = fetchzip {
     url = "https://www.yworks.com/resources/yed/demo/${pname}-${version}.zip";
-    sha256 = "sha256-GHYdvWie2k9YarS9DaA4bExswV3UQ26O8+7K/6yvtac=";
+    sha256 = "sha256-MboljULek5vCcHpRFL9kdT4AROTD774AOBYeOTzcdig=";
   };
 
   nativeBuildInputs = [ makeWrapper unzip wrapGAppsHook ];
