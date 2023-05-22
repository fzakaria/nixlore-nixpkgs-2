From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shairport-sync: 4.1.1 -> 4.2
Date: Mon, 22 May 2023 13:43:58 +0000
Message-ID: <233428.patch.643bcfcfde6a@nixpkgs.nixlore.dev>
In-Reply-To: <233428@nixpkgs.nixlore.dev>
References: <233428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233428/commits/643bcfcfde6a68cdd8b00d65e61fc03718f78f9f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/shairport-sync/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index 40a02c3ce084..0325b350ace7 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -39,14 +39,14 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "4.1.1";
+  version = "4.2";
   pname = "shairport-sync";
 
   src = fetchFromGitHub {
-    rev = version;
+    rev = "refs/tags/${version}";
     repo = "shairport-sync";
     owner = "mikebrady";
-    hash = "sha256-EKt5mH9GmzeR4zdPDFOt26T9STpG1khVrY4DFIv5Maw=";
+    hash = "sha256-ru2iaXSgS+w2ktqGLGC9SiYztkmmOQVzHaeLwMqvMzk=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
