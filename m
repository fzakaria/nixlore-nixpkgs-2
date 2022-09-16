From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .gitignore: add result ignore, accept python module
Date: Fri, 16 Sep 2022 08:38:39 +0000
Message-ID: <191462.patch.006ed159b5cf@nixpkgs.nixlore.dev>
In-Reply-To: <191462@nixpkgs.nixlore.dev>
References: <191462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191462/commits/006ed159b5cf64309e2b37c1dd6bfd4b46fce0f8
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitignore b/.gitignore
index 3bd5fe66df49..e2df971a5289 100644
--- a/.gitignore
+++ b/.gitignore
@@ -6,6 +6,8 @@
 .vscode/
 outputs/
 result-*
+result
+!pkgs/development/python-modules/result
 /doc/NEWS.html
 /doc/NEWS.txt
 /doc/manual.html
