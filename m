From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-later: add to all packages
Date: Mon, 30 May 2022 10:17:12 +0000
Message-ID: <175454.patch.daef7d854ff6@nixpkgs.nixlore.dev>
In-Reply-To: <175454@nixpkgs.nixlore.dev>
References: <175454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175454/commits/daef7d854ff6b19c5cd7cd03df2169e4881bdd01
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index daec3fc67ba3..81cf8d10270c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14834,6 +14834,8 @@ with pkgs;
 
   ansible-doctor = with python3.pkgs; toPythonApplication ansible-doctor;
 
+  ansible-later = with python3.pkgs; toPythonApplication ansible-later;
+
   ansible-lint = with python3.pkgs; toPythonApplication ansible-lint;
 
   antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix {
