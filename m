From: "cvoges12" <38054771+cvoges12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: sec17.27.1.2.1 python38 -> python39
Date: Sat, 29 Apr 2023 19:45:37 +0000
Message-ID: <228976.patch.c9bbc5dcdcb8@nixpkgs.nixlore.dev>
In-Reply-To: <228976@nixpkgs.nixlore.dev>
References: <228976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228976/commits/c9bbc5dcdcb8faf6dc8d24a0d28a3ae0f88b7e8c
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 88d57618d05d..89a0acdcd490 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -412,7 +412,7 @@ with import <nixpkgs> {};
       };
     };
 
-  in python38.withPackages (ps: [ps.numpy my_toolz])
+  in python39.withPackages (ps: [ps.numpy my_toolz])
 ).env
 ```
 
