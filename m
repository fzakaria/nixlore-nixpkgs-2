From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uxn: add jtrees as maintainer
Date: Thu, 26 Aug 2021 00:23:32 +0000
Message-ID: <135723.patch.9120445fd738@nixpkgs.nixlore.dev>
In-Reply-To: <135723@nixpkgs.nixlore.dev>
References: <135723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135723/commits/9120445fd7386ae878b2aef8527fed1e772827d4
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 pkgs/misc/uxn/default.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4235741d38d8..2b7c1d46cf1d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5012,6 +5012,12 @@
     githubId = 705123;
     name = "Jan Tojnar";
   };
+  jtrees = {
+    email = "me@jtrees.io";
+    github = "jtrees";
+    githubId = 5802758;
+    name = "Joshua Trees";
+  };
   juaningan = {
     email = "juaningan@gmail.com";
     github = "juaningan";
diff --git a/pkgs/misc/uxn/default.nix b/pkgs/misc/uxn/default.nix
index 7a47d0dbcc0a..cdcb078e1627 100644
--- a/pkgs/misc/uxn/default.nix
+++ b/pkgs/misc/uxn/default.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
     description = "An assembler and emulator for the Uxn stack-machine";
     homepage = "https://wiki.xxiivv.com/site/uxn.html";
     licence = licenses.mit;
+    maintainers = [ maintainers.jtrees ];
   };
 }
