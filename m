From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: Use POSIX syntax to source file
Date: Tue, 29 Nov 2022 06:30:06 +0000
Message-ID: <203562.patch.ae468be0e67c@nixpkgs.nixlore.dev>
In-Reply-To: <203562@nixpkgs.nixlore.dev>
References: <203562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203562/commits/ae468be0e67c58e0e397e8ed4f8a92621c70ac32
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids bashism in case another shell is active.
---
 doc/using/configuration.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 1bf18eab5710..0391af0f1760 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -319,7 +319,7 @@ if [ -d "${HOME}/.nix-profile/etc/profile.d" ]; then
 fi
 ```
 
-Now just run `source "${HOME}/.profile"` and you can start loading man pages from your environment.
+Now just run `. "${HOME}/.profile"` and you can start loading man pages from your environment.
 
 ### GNU info setup {#sec-gnu-info-setup}
 
