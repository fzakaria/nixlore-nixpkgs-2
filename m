From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wf-recorder: 0.4.0 -> 0.4.1
Date: Thu, 24 Aug 2023 06:11:06 +0000
Message-ID: <251093.patch.910160c8c048@nixpkgs.nixlore.dev>
In-Reply-To: <251093@nixpkgs.nixlore.dev>
References: <251093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251093/commits/910160c8c048ea6f17ca411147c4ea8a23f21198
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/wf-recorder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/wf-recorder/default.nix b/pkgs/applications/video/wf-recorder/default.nix
index 4897459d993f4..8799455834a95 100644
--- a/pkgs/applications/video/wf-recorder/default.nix
+++ b/pkgs/applications/video/wf-recorder/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wf-recorder";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "ammen99";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-HSNogz99fh25bGnYrIFkQC8SZ/EjG9Ak1kQpVmSlliU=";
+    hash = "sha256-SXPXvKXn236oO1WakkMNql3lj2flYYlmArVHGomH0/k=";
   };
 
   nativeBuildInputs = [ meson ninja pkg-config wayland-scanner scdoc ];
