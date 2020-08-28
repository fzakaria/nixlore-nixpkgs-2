From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] kibana7: 7.5.1 -> 7.8.1
Date: Fri, 28 Aug 2020 11:01:07 +0000
Message-ID: <96533.patch.4e817b3d807b@nixpkgs.nixlore.dev>
In-Reply-To: <96533@nixpkgs.nixlore.dev>
References: <96533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96533/commits/4e817b3d807bea718ab90b12720dff99e3825701
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/kibana/7.x.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/kibana/7.x.nix b/pkgs/development/tools/misc/kibana/7.x.nix
index dc3beb9866c0..0b21d9150847 100644
--- a/pkgs/development/tools/misc/kibana/7.x.nix
+++ b/pkgs/development/tools/misc/kibana/7.x.nix
@@ -18,12 +18,12 @@ let
   shas =
     if enableUnfree
     then {
-      x86_64-linux  = "1wq4fc2fifkg1qz7nxdfb4yi2biay8cgdz7kl5k0p37sxn0sbkja";
-      x86_64-darwin = "06346kj7bv49py49pmmnmh8m24322m88v1af19909pj9cxgd0p6v";
+      x86_64-linux  = "1v7ffvyxcmgzba2ny1dw5zh4i91s0jgi9vl14mvw1jzkkv2mw7pb";
+      x86_64-darwin = "03ny6gaf89gs2kpvkbj9c4bncydh0afg4xqz021jklkmik4jyd0g";
     }
     else {
-      x86_64-linux  = "0ygpmcm6wdcnvw8azwqc5257lyic7yw31rqvm2pw3afhpha62lpj";
-      x86_64-darwin = "0xy81g0bhxp47p29kkkh5llfzqkzqzr5dk50ap2hy0hjw33ld6g1";
+      x86_64-linux  = "06vbxg9346hkasy62fh9rygna4kp237563lcfc7zlncqaar0wsjr";
+      x86_64-darwin = "1y5fr2sq4g21vk0mnpdksgwqkm9cq9wgpyb6qj685ps06ccg3bng";
     };
 
 in stdenv.mkDerivation rec {
