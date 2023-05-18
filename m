From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fiano: add jmbaur as maintainer
Date: Thu, 18 May 2023 22:57:25 +0000
Message-ID: <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
In-Reply-To: <232715@nixpkgs.nixlore.dev>
References: <232715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232715/commits/e8d796f8abcb536834e690ddf5cdc4aca2e583cd
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/tools/misc/fiano/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cf0fadb5425d..89e6f24e8601 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7490,6 +7490,12 @@
     githubId = 8900;
     name = "Johan Magnus Jonsson";
   };
+  jmbaur = {
+    email = "jaredbaur@fastmail.com";
+    github = "jmbaur";
+    githubId = 45740526;
+    name = "Jared Baur";
+  };
   jmc-figueira = {
     email = "business+nixos@jmc-figueira.dev";
     github = "jmc-figueira";
diff --git a/pkgs/tools/misc/fiano/default.nix b/pkgs/tools/misc/fiano/default.nix
index 2fc0c8fbe9c6..ba4b415b283e 100644
--- a/pkgs/tools/misc/fiano/default.nix
+++ b/pkgs/tools/misc/fiano/default.nix
@@ -35,5 +35,6 @@ buildGoModule rec {
     homepage = "https://github.com/linuxboot/fiano";
     changelog = "https://github.com/linuxboot/fiano/blob/v${version}/RELEASES.md";
     license = licenses.bsd3;
+    maintainers = [ maintainers.jmbaur ];
   };
 }
