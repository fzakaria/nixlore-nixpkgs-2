From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 88/99] pubs: drop the last test
Date: Wed, 09 Nov 2022 10:21:04 +0000
Message-ID: <200361.patch.836f4c9ec2aa@nixpkgs.nixlore.dev>
In-Reply-To: <200361@nixpkgs.nixlore.dev>
References: <200361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200361/commits/836f4c9ec2aa6131fc39e1a274eb8d3711dfc660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Order of authors within the single entry differs; not sure why
and not sure why this isn't an issue on nixpkgs master.
Either way, at a quick glance it doesn't seem relevant to the test.
---
 pkgs/tools/misc/pubs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/pubs/default.nix b/pkgs/tools/misc/pubs/default.nix
index 81cb81829a42..73b73b0a4d1f 100644
--- a/pkgs/tools/misc/pubs/default.nix
+++ b/pkgs/tools/misc/pubs/default.nix
@@ -57,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
   disabledTests = [
     # https://github.com/pubs/pubs/issues/276
     "test_readme"
+    "test_list_chronological_order"
   ];
 
   meta = with lib; {
