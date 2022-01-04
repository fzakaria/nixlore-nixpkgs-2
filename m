From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/go: remove platform from example
Date: Tue, 04 Jan 2022 11:40:25 +0000
Message-ID: <153464.patch.959e89f7552d@nixpkgs.nixlore.dev>
In-Reply-To: <153464@nixpkgs.nixlore.dev>
References: <153464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153464/commits/959e89f7552df838daa1208769c7d913f7496e8f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should only be set if the package doesn't work with the default platforms
---
 doc/languages-frameworks/go.section.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 7cbf51c8e373..5f1838cd6fc7 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -34,7 +34,6 @@ pet = buildGoModule rec {
     homepage = "https://github.com/knqyf263/pet";
     license = licenses.mit;
     maintainers = with maintainers; [ kalbasit ];
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
 ```
