From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup
Date: Thu, 16 Feb 2023 14:51:51 +0000
Message-ID: <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
In-Reply-To: <216650@nixpkgs.nixlore.dev>
References: <216650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216650/commits/a44f389aaef18a7d5435bbc6d9b0a01f17ad06dd
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 15066ec24560..8313bbe42015 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -97,7 +97,7 @@ genericBuild
 
 ### Building a `stdenv` package in `nix-shell` {#sec-building-stdenv-package-in-nix-shell}
 
-To build a `stdenv` package in a `nix-shell`, use
+To build a `stdenv` package in a [`nix-shell`](https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html), use
 
 ```bash
 nix-shell '<nixpkgs>' -A some_package
@@ -108,7 +108,7 @@ eval ${configurePhase:-configurePhase}
 eval ${buildPhase:-buildPhase}
 ```
 
-To modify a phase, first print it with
+To modify a [phase](#sec-stdenv-phases), first print it with
 
 ```bash
 type buildPhase
