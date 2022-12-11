From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] etesync-dav: use python39
Date: Sun, 11 Dec 2022 20:44:04 +0000
Message-ID: <205675.patch.e765027f6bf1@nixpkgs.nixlore.dev>
In-Reply-To: <205675@nixpkgs.nixlore.dev>
References: <205675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205675/commits/e765027f6bf133c679967f1249bbc0fb4911ec85
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/etesync-dav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index e8865d25f94e..bda6ba781d0d 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -1,11 +1,11 @@
 { lib
 , stdenv
-, python3
+, python39
 , radicale3
 }:
 
 let
-  python = python3.override {
+  python = python39.override {
     packageOverrides = self: super: {
       flask-wtf = super.flask-wtf.overridePythonAttrs (old: rec {
         version = "0.15.1";
