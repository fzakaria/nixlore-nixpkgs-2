From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: Add link to changelog in update.py
Date: Tue, 13 Jun 2023 10:56:22 +0000
Message-ID: <237542.patch.7ff0f39d9ce9@nixpkgs.nixlore.dev>
In-Reply-To: <237542@nixpkgs.nixlore.dev>
References: <237542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237542/commits/7ff0f39d9ce979cfc6afac963c89ac66d31c0007
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34a020485b61435917d51d2a2a97fd45efd98b6d)
---
 pkgs/applications/version-management/gitlab/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index acad2da3dc5b..1abdd9bde0df 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -364,7 +364,7 @@ def commit_container_registry(old_version: str, new_version: str) -> None:
             "git",
             "commit",
             "--message",
-            f"gitlab-container-registry: {old_version} -> {new_version}",
+            f"gitlab-container-registry: {old_version} -> {new_version}\n\nhttps://gitlab.com/gitlab-org/container-registry/-/blob/v{new_version}-gitlab/CHANGELOG.md",
         ],
         cwd=GITLAB_DIR,
     )
