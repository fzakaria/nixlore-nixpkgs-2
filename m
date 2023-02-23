From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add `result` to .gitignore
Date: Thu, 23 Feb 2023 16:22:27 +0000
Message-ID: <217865.patch.07ee3496ca81@nixpkgs.nixlore.dev>
In-Reply-To: <217865@nixpkgs.nixlore.dev>
References: <217865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217865/commits/07ee3496ca816ae0b0a86f71ed0862abd9933dd3
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure the local `result` symlink from an earlier build isn't copied to
the store.
---
 doc/.gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/.gitignore b/doc/.gitignore
index b5c58be03d15..e532ed0eb9c8 100644
--- a/doc/.gitignore
+++ b/doc/.gitignore
@@ -6,3 +6,5 @@ functions/library/locations.xml
 highlightjs
 manual-full.xml
 out
+result
+result-*
