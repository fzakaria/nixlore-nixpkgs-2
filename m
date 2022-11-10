From: "DavidCrompton1192@gmail.com" <DavidCrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Add to maintainers
Date: Thu, 10 Nov 2022 22:39:22 +0000
Message-ID: <200597.patch.5b89749f65dd@nixpkgs.nixlore.dev>
In-Reply-To: <200597@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597/commits/5b89749f65ddeb86c8aeb6bc7fb2c42808d26cfa
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ++++++
 pkgs/development/tools/tic80/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4ee00d45446..bf2b25b1eef1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3134,6 +3134,12 @@
     githubId = 6754950;
     name = "David Armstrong Lewis";
   };
+  davidcromp = {
+    email = "davidcrompton1192@gmail.com";
+    github = "DavidCromp";
+    githubId = 10701143;
+    name = "David Crompton";
+  };
   davidrusu = {
     email = "davidrusu.me@gmail.com";
     github = "davidrusu";
diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
index d2d43bcc740f..d97e9e5fcedc 100644
--- a/pkgs/development/tools/tic80/default.nix
+++ b/pkgs/development/tools/tic80/default.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     homepage = "https://tic80.com";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ davidcromp ];
   };
 }
