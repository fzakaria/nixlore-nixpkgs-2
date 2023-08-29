From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] doc/fetchers: fetchDebianPatch: don't imply how long a patch remains available
Date: Tue, 29 Aug 2023 22:35:48 +0000
Message-ID: <252225.patch.d613fb52c927@nixpkgs.nixlore.dev>
In-Reply-To: <252225@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225/commits/d613fb52c927a84b79039d239c3484b0e1740f70
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index 02c2cfe2c191c..ba105764904c4 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -123,8 +123,8 @@ Patches are fetched from `sources.debian.org`, and so must come from a
 package version that was uploaded to the Debian archive.  Packages may
 be removed from there once that specific version isn't in any suite
 anymore (stable, testing, unstable, etc.), so maintainers should use
-`copy-tarballs.pl` to archive the patch if it needs to be available in
-the very long-term.
+`copy-tarballs.pl` to archive the patch if it needs to be available
+longer-term.
 
 [Debian revision number]: https://www.debian.org/doc/debian-policy/ch-controlfields.html#version
 
