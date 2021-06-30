From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shared-mime-info: strictDeps = true
Date: Wed, 30 Jun 2021 18:26:00 +0000
Message-ID: <128803.patch.ac16aa4cbb4b@nixpkgs.nixlore.dev>
In-Reply-To: <128803@nixpkgs.nixlore.dev>
References: <128803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128803/commits/ac16aa4cbb4b893437011e8b2e54e2967907ae65
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/shared-mime-info/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index 21ea4bd9e38c..416bf0095188 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation rec {
     glib
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dupdate-mimedb=true"
   ];
