From: "Joscha Loos" <j.loos@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollum: add maintainer
Date: Sun, 02 Jul 2023 11:25:04 +0000
Message-ID: <241088.patch.1130d57afb05@nixpkgs.nixlore.dev>
In-Reply-To: <241088@nixpkgs.nixlore.dev>
References: <241088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241088/commits/1130d57afb05ef863cb2dfdadae917fd6cc957c7
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 5 +++++
 nixos/modules/services/misc/gollum.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a4b05b741837..45b190329051 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8009,6 +8009,11 @@
     github = "jorsn";
     githubId = 4646725;
   };
+  joscha = {
+    name = "joscha Loos";
+    email = "j.loos@posteo.net";
+    githubId = 57965027;
+  };
   joshniemela = {
     name = "Joshua Niemelä";
     email = "josh@jniemela.dk";
diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index b73528abaf65..d607e92e5ec9 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -154,5 +154,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ erictapen bbenno ];
+  meta.maintainers = with lib.maintainers; [ erictapen bbenno joscha ];
 }
