From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-musicfox: 4.0.3 -> 4.0.4
Date: Fri, 21 Apr 2023 12:17:55 +0000
Message-ID: <227436.patch.7f4751869acd@nixpkgs.nixlore.dev>
In-Reply-To: <227436@nixpkgs.nixlore.dev>
References: <227436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227436/commits/7f4751869acdaed3e35b005d768b9817ca6e77f0
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/go-musicfox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
index a2e3cbc44cf7..a1bb5bcef5c4 100644
--- a/pkgs/applications/audio/go-musicfox/default.nix
+++ b/pkgs/applications/audio/go-musicfox/default.nix
@@ -10,13 +10,13 @@
 # gcc only supports objc on darwin
 buildGoModule.override { stdenv = clangStdenv; } rec {
   pname = "go-musicfox";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "anhoder";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-6JOD0RsZY79jLYJqPrzc43jgR03XQEfa8B0mGvlIkF4=";
+    hash = "sha256-EPORD8jDmTnCm/ON1Vz2R7DpFVyAR8q7r2KZyKTiGr4=";
   };
 
   deleteVendor = true;
