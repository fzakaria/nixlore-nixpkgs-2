From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update doc/builders/images/dockertools.section.md
Date: Mon, 23 May 2022 10:05:03 +0000
Message-ID: <174093.patch.4393ed86794f@nixpkgs.nixlore.dev>
In-Reply-To: <174093@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093/commits/4393ed86794fa4e66161829d56937c8f135697ce
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 doc/builders/images/dockertools.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 29b5245d687e..89b35841d755 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -336,7 +336,7 @@ It also provides a `/etc/nsswitch.conf`, configuring NSS host resolution to
 first check `/etc/hosts`, before checking DNS, as the default in the absence of
 a config file (`dns [!UNAVAIL=return] files`) is quite unexpected.
 
-You usually might to pair it with binSh, which provides `bin/sh` as a symlink
+You can pair it with `binSh`, which provides `bin/sh` as a symlink
 to `bashInteractive` (as `/bin/sh` is configured as a shell).
 
 ```nix
