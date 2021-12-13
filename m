From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers/team-list: add more maintainers to bazel
Date: Mon, 13 Dec 2021 12:57:08 +0000
Message-ID: <150529.patch.abfd528c6ceb@nixpkgs.nixlore.dev>
In-Reply-To: <150529@nixpkgs.nixlore.dev>
References: <150529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150529/commits/abfd528c6cebec468e0c07e1320436f829faa58f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the answers in
https://github.com/NixOS/nixpkgs/pull/150529
---
 maintainers/team-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 85e92de9504e..377fc02fef5a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -32,6 +32,13 @@ with lib.maintainers; {
   bazel = {
     members = [
       mboes
+      marsam
+      uri-canva
+      cbley
+      olebedev
+      groodt
+      aherrmann
+      ylecornec
     ];
     scope = "Bazel build tool & related tools https://bazel.build/";
   };
