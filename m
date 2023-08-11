From: "Chris Mills" <7100370+chriscoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add chriscoffee as maintainer
Date: Fri, 11 Aug 2023 10:31:00 +0000
Message-ID: <248514.patch.25368969cc04@nixpkgs.nixlore.dev>
In-Reply-To: <248514@nixpkgs.nixlore.dev>
References: <248514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248514/commits/25368969cc046e4521f514a1527806678007dfb8
X-GitHub-Login: chriscoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given statement in
https://github.com/NixOS/nixpkgs/pull/241666#discussion_r1290600313 I've
split out the commit and put it into it's own PR. I didn't know at the
time that this was the workflow required as a prerequisite to commiting.
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7962de9150cd..28c48c4d192f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3022,6 +3022,12 @@
     githubId = 538538;
     name = "Bryan Richter";
   };
+  chriscoffee = {
+    email = "millscj01@gmail.com";
+    github = "chriscoffee";
+    githubId = 7100370;
+    name = "Chris Mills";
+  };
   chrisjefferson = {
     email = "chris@bubblescope.net";
     github = "ChrisJefferson";
