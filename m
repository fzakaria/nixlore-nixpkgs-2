From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-musicfox: 4.0.0 -> 4.0.1
Date: Tue, 11 Apr 2023 23:20:12 +0000
Message-ID: <225821.patch.c581a52a41b0@nixpkgs.nixlore.dev>
In-Reply-To: <225821@nixpkgs.nixlore.dev>
References: <225821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225821/commits/c581a52a41b028bf9c994f2e1ad719c643ce8965
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/go-musicfox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
index 1faba8f80e51..e6d409db40d3 100644
--- a/pkgs/applications/audio/go-musicfox/default.nix
+++ b/pkgs/applications/audio/go-musicfox/default.nix
@@ -10,13 +10,13 @@
 # gcc only supports objc on darwin
 buildGoModule.override { stdenv = clangStdenv; } rec {
   pname = "go-musicfox";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "anhoder";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-nhUsudytVSY/wbaP8ZuXurU2rxQPPblgPGdEyGjVpG4=";
+    hash = "sha256-eOcQWw5wXU59/EzDLk028mV/Ro6Ii0DYcp4wdDedhrA=";
   };
 
   deleteVendor = true;
