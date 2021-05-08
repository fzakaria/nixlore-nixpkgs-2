From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.5.12 -> 0.7.1
Date: Sat, 08 May 2021 15:10:57 +0000
Message-ID: <122202.patch.598ceac560d7@nixpkgs.nixlore.dev>
In-Reply-To: <122202@nixpkgs.nixlore.dev>
References: <122202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122202/commits/598ceac560d7cc1210d525f5ed8c5044a65eaa28
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index bcb5beff2875..a17ac6c39db9 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -1,17 +1,17 @@
 { lib, rustPlatform, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
-  name = "xplr";
-  version = "0.5.12";
+  pname = "xplr";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "sayanarijit";
-    repo = name;
+    repo = pname;
     rev = "v${version}";
-    sha256 = "0dmqa56sxyvrq03rpf9yczp75zk44s79ilz6kbykdghp0d9lyldf";
+    sha256 = "1yg6896p0rdhyrgzrqzprvradmhhxvxg0nwyb52bdah61ng1wz9x";
   };
 
-  cargoSha256 = "1mb1rfax91cbi2wvshl8jsfykx9kfwff8fkqa7rc4plqxnz0qxkx";
+  cargoSha256 = "1spikgp33asiwnxwaznx9hc5i7a7cy8l4iyj0hl5445l5km6arr4";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
