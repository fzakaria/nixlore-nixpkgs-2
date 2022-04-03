From: "J XD" <xdjiaxd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Add myself to maintainers list
Date: Sun, 03 Apr 2022 11:25:58 +0000
Message-ID: <167023.patch.4a2a7b74f05c@nixpkgs.nixlore.dev>
In-Reply-To: <167023@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023/commits/4a2a7b74f05ccbc8e003490a776858f1c4c3caf1
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 6 ++++++
 pkgs/applications/misc/sioyek/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7cae29a1eefe..e0587d20c5a2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9910,6 +9910,12 @@
       fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A";
     }];
   };
+  podocarp = {
+    email = "xdjiaxd@gmail.com";
+    github = "podocarp";
+    githubId = 10473184;
+    name = "Jia Xiaodong";
+  };
   polendri = {
     email = "paul@ijj.li";
     github = "polendri";
diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
index 8b7bae60587f..fb39f2912333 100644
--- a/pkgs/applications/misc/sioyek/default.nix
+++ b/pkgs/applications/misc/sioyek/default.nix
@@ -52,5 +52,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/ahrm/sioyek/releases";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
+    maintainers = [ mainterners.podocarp ];
   };
 }
