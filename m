From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] emacs generic.nix: require `pname`
Date: Mon, 12 Jun 2023 13:32:32 +0000
Message-ID: <237354.patch.7d05400f0d68@nixpkgs.nixlore.dev>
In-Reply-To: <237354@nixpkgs.nixlore.dev>
References: <237354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237354/commits/7d05400f0d685d94d787d676984904533aded4b1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, remove versionModifier and name

(cherry picked from commit 6a6110bd76cfd8715f47217e2ca2aab1585b4528)
---
 pkgs/applications/editors/emacs/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index ddfdbe337186..8f8a3665acb0 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -1,7 +1,5 @@
-{ pname ? "emacs"
+{ pname
 , version
-, versionModifier ? ""
-, name ? "emacs-${version}${versionModifier}"
 , variant
 , src
 , patches ? _: [ ]
