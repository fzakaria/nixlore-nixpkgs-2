From: "Evan Petousis" <evan@petousis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yabai: move comment
Date: Mon, 29 Aug 2022 07:42:30 +0000
Message-ID: <188781.patch.fa68a4b2e678@nixpkgs.nixlore.dev>
In-Reply-To: <188781@nixpkgs.nixlore.dev>
References: <188781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188781/commits/fa68a4b2e678ba6214c0eebed0e6051ff664720c
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 384f01f005e1..e7485611bb91 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -1,14 +1,10 @@
 { lib, stdenv, fetchzip }:
 
- /*
- This cannot be built from source as it requires entitlements and
- for that it needs to be code signed.
- */
-
 stdenv.mkDerivation rec {
   pname = "yabai";
   version = "4.0.2";
 
+  # This cannot be built from source as it requires entitlements and for that it needs to be code signed.
   src = fetchzip {
     url = "https://github.com/koekeishiya/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";
     sha256 = "00nxzk1g0hd8jqd1r0aig6wdsbpk60551qxnvvqb9475i8qbzjf6";
