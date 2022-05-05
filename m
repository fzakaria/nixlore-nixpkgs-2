From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] doc/testers: Mention nixosTests in nixosTest doc
Date: Thu, 05 May 2022 10:56:07 +0000
Message-ID: <171647.patch.e8ffb6a72708@nixpkgs.nixlore.dev>
In-Reply-To: <171647@nixpkgs.nixlore.dev>
References: <171647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171647/commits/e8ffb6a727081632781ac1051cf5b192f7cf5cd3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/testers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
index 06434c0467e6..c6fb71de0180 100644
--- a/doc/builders/testers.chapter.md
+++ b/doc/builders/testers.chapter.md
@@ -85,7 +85,7 @@ tests.fetchgit = invalidateFetcherByDrvHash fetchgit {
 
 Run a NixOS VM network test using this evaluation of Nixpkgs.
 
-NOTE: This function is primarily for external use. NixOS itself uses `make-test-python.nix` directly.
+NOTE: This function is primarily for external use. NixOS itself uses `make-test-python.nix` directly. Packages defined in Nixpkgs [reuse NixOS tests via `nixosTests`, plural](#ssec-nixos-tests-linking).
 
 It is mostly equivalent to the function `import ./make-test-python.nix` from the
 [NixOS manual](https://nixos.org/nixos/manual/index.html#sec-nixos-tests),
