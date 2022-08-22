From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update doc/languages-frameworks/rust.section.md
Date: Mon, 22 Aug 2022 21:30:23 +0000
Message-ID: <187919.patch.618d8e6a6245@nixpkgs.nixlore.dev>
In-Reply-To: <187919@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919/commits/618d8e6a62455729200843a9f31a5bf1a465a739
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 2b4b01718d70..c2eba3f1481d 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -693,7 +693,7 @@ In particular, note that the argument given as `--src` is copied
 verbatim to the source. If we look at a more complicated
 dependencies, for instance by adding a single line `libc="*"` to our
 `Cargo.toml`, we first need to run `cargo build` to update the
-`Cargo.lock`. Then, `carnix` needs to be run again, and produces the
+`Cargo.lock`. Then, `crate2nix` needs to be run again, and produces the
 following nix file:
 
 ```nix
