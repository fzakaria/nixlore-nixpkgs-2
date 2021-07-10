From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add unclechu
Date: Sat, 10 Jul 2021 02:28:15 +0000
Message-ID: <129813.patch.00be69adb15c@nixpkgs.nixlore.dev>
In-Reply-To: <129813@nixpkgs.nixlore.dev>
References: <129813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129813/commits/00be69adb15ca5332ffe41d636c5f76822130eb2
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Viacheslav Lotsmanov

(cherry picked from commit 4492c776eb4245cbe10e025197304a01239881e5)

Conflicts:
maintainers/maintainer-list.nix (“ulrikstrid” user wasn’t there but in
master branch “unclechu” goes right after it)
---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index eb42ca53cd2c..5389c52864eb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10381,6 +10381,16 @@
     githubId = 347983;
     name = "Udo Spallek";
   };
+  unclechu = {
+    name = "Viacheslav Lotsmanov";
+    email = "lotsmanov89@gmail.com";
+    github = "unclechu";
+    githubId = 799353;
+    keys = [{
+      longkeyid = "rsa4096/0xD276FF7467007335";
+      fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335";
+    }];
+  };
   unode = {
     email = "alves.rjc@gmail.com";
     github = "unode";
