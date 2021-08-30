From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: Ignore JetBrains IDEA configuration
Date: Mon, 30 Aug 2021 01:54:34 +0000
Message-ID: <136135.patch.0afd6fe4cb59@nixpkgs.nixlore.dev>
In-Reply-To: <136135@nixpkgs.nixlore.dev>
References: <136135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136135/commits/0afd6fe4cb591f92a967b54c13104a6967eb4e89
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index b166a78d7d70..1a41704c9be3 100644
--- a/.gitignore
+++ b/.gitignore
@@ -2,6 +2,7 @@
 ,*
 .*.swp
 .*.swo
+.idea/
 result
 result-*
 /doc/NEWS.html
