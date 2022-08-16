From: "Alexo" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] dockerTools: update doc
Date: Tue, 16 Aug 2022 14:49:15 +0000
Message-ID: <186975.patch.f301a74c435d@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/f301a74c435dae796061aa8605990a08c565e53b
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 doc/builders/images/dockertools.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index feb117dc4c3e..7637dc9e7d25 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -258,7 +258,7 @@ pullImage {
 
 - `sha256` is the checksum of the whole fetched image. This argument is required.
 
-The host information (arch and cpu variant if available) will be used to fetch the correct image. The target os is set to `linux` by default and can't be changed to another os.
+The host information (arch and cpu variant if available) will be used to fetch the correct image. You can fetch images for a different platform by using the Nixpkgs cross compilation functionality.
 
 `nix-prefetch-docker` command can be used to get required image parameters:
 
