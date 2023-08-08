From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgeddon: 11.11 -> 11.20
Date: Tue, 08 Aug 2023 09:48:04 +0000
Message-ID: <247903.patch.b83ae401882a@nixpkgs.nixlore.dev>
In-Reply-To: <247903@nixpkgs.nixlore.dev>
References: <247903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247903/commits/b83ae401882a862427d25615d9ad0080d1818f26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v1s1t0r1sh3r3/airgeddon/compare/refs/tags/v11.11...v11.20

Changelog: https://github.com/v1s1t0r1sh3r3/airgeddon/blob/v11.20/CHANGELOG.md
---
 pkgs/tools/networking/airgeddon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
index 5574a877c0d0..fbdf78c0f582 100644
--- a/pkgs/tools/networking/airgeddon/default.nix
+++ b/pkgs/tools/networking/airgeddon/default.nix
@@ -109,13 +109,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "airgeddon";
-  version = "11.11";
+  version = "11.20";
 
   src = fetchFromGitHub {
     owner = "v1s1t0r1sh3r3";
     repo = "airgeddon";
     rev = "refs/tags/v${version}";
-    hash = "sha256-3Rx1tMRIpSk+IEJGOs+t+kDlvGHYOx1IOSi+663uzrw=";
+    hash = "sha256-54TEoHlHOzABXhsxA3Dp2OZmT886JIWeOs7mH1rrYCM=";
   };
 
   strictDeps = true;
