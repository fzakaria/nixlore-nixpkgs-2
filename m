From: "Cody Hiar" <cody@hiar.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Updating sha256 to more realistic example
Date: Tue, 28 Jun 2022 21:18:17 +0000
Message-ID: <179489.patch.9c292dd02ee6@nixpkgs.nixlore.dev>
In-Reply-To: <179489@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489/commits/9c292dd02ee67c47b15789a5709d9a544ed392b7
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index 3d89410f9723..f4c81d4d269d 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -14,7 +14,7 @@ For example, consider the following fetcher:
 ```nix
 fetchurl {
   url = "http://www.example.org/hello-1.0.tar.gz";
-  sha256 = "1111111111111111111111111111111111111111111111111111";
+  sha256 = "0v6r3wwnsk5pdjr188nip3pjgn1jrn5pc5ajpcfy6had6b3v4dwm";
 };
 ```
 
@@ -23,7 +23,7 @@ A common mistake is to update a fetcher’s URL, or a version parameter, without
 ```nix
 fetchurl {
   url = "http://www.example.org/hello-1.1.tar.gz";
-  sha256 = "1111111111111111111111111111111111111111111111111111";
+  sha256 = "0v6r3wwnsk5pdjr188nip3pjgn1jrn5pc5ajpcfy6had6b3v4dwm";
 };
 ```
 
