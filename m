From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove trailing whitespace3
Date: Fri, 14 May 2021 23:58:03 +0000
Message-ID: <123051.patch.a2d9e4b223cc@nixpkgs.nixlore.dev>
In-Reply-To: <123051@nixpkgs.nixlore.dev>
References: <123051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123051/commits/a2d9e4b223cc606e85ee7c5c71e8734900557448
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dhall.section.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
index 81ba0876a4d5..6ff397237a86 100644
--- a/doc/languages-frameworks/dhall.section.md
+++ b/doc/languages-frameworks/dhall.section.md
@@ -362,15 +362,15 @@ If we try to rebuild that expression the build will fail:
 ```
 $ nix build --file ./example.nix dhallPackages.true
 builder for '/nix/store/0f1hla7ff1wiaqyk1r2ky4wnhnw114fi-true.drv' failed with exit code 1; last 10 log lines:
-  
+
   Dhall was compiled without the 'with-http' flag.
-  
+
   The requested URL was: https://prelude.dhall-lang.org/v19.0.0/package.dhall
-  
-  
+
+
   4│       https://prelude.dhall-lang.org/v19.0.0/package.dhall
   5│         sha256:eb693342eb769f782174157eba9b5924cf8ac6793897fc36a31ccbd6f56dafe2
-  
+
   /nix/store/rsab4y99h14912h4zplqx2iizr5n4rc2-true.dhall:4:7
 [1 built (1 failed), 0.0 MiB DL]
 error: build of '/nix/store/0f1hla7ff1wiaqyk1r2ky4wnhnw114fi-true.drv' failed
