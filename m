From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: 24.3 -> 24.4
Date: Wed, 04 Oct 2023 21:11:47 +0000
Message-ID: <259062.patch.73cd37cec957@nixpkgs.nixlore.dev>
In-Reply-To: <259062@nixpkgs.nixlore.dev>
References: <259062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259062/commits/73cd37cec957de7756ce8b6f7f506581ad8825ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/24.nix b/pkgs/development/libraries/protobuf/24.nix
index abf9096c8431..6741b8afe52e 100644
--- a/pkgs/development/libraries/protobuf/24.nix
+++ b/pkgs/development/libraries/protobuf/24.nix
@@ -1,6 +1,6 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix ({
-  version = "24.3";
-  hash = "sha256-wXGQW/o674DeLXX2IlyZskl5OrBcSRptOMoJqLQGm94=";
+  version = "24.4";
+  hash = "sha256-I+Xtq4GOs++f/RlVff9MZuolXrMLmrZ2z6mkBayqQ2s=";
 } // args)
