From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] protobuf3_19: 3.19.0 -> 3.19.3
Date: Wed, 12 Jan 2022 14:00:42 +0000
Message-ID: <154765.patch.e55ed8fae10f@nixpkgs.nixlore.dev>
In-Reply-To: <154765@nixpkgs.nixlore.dev>
References: <154765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154765/commits/e55ed8fae10fcba324356f32d69369f74ccf1aaa
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/protocolbuffers/protobuf/releases/tag/v3.19.1
https://github.com/protocolbuffers/protobuf/releases/tag/v3.19.2
https://github.com/protocolbuffers/protobuf/releases/tag/v3.19.3
---
 pkgs/development/libraries/protobuf/3.19.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/3.19.nix b/pkgs/development/libraries/protobuf/3.19.nix
index 727bf511d581..7e2be4bec04c 100644
--- a/pkgs/development/libraries/protobuf/3.19.nix
+++ b/pkgs/development/libraries/protobuf/3.19.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }:
 
 callPackage ./generic-v3.nix {
-  version = "3.19.0";
-  sha256 = "0rx4r4d7hqr0gi3v90jbkm2lnkj9p37dhgwx9d0w7kgh3rvr4i7g";
+  version = "3.19.3";
+  sha256 = "sha256-nA6L064MuyP5Si4MCLk2yg8PDM7RWggFEGQyibputYQ=";
 }
