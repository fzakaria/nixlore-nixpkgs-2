From: "Maximilian Ehlers" <2843450+b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Updates meta.chapter.md with a reference link to the usage of the package description field instead of referring to nix-env
Date: Thu, 14 Sep 2023 14:50:02 +0000
Message-ID: <255127.patch.bd9ad5348926@nixpkgs.nixlore.dev>
In-Reply-To: <255127@nixpkgs.nixlore.dev>
References: <255127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255127/commits/bd9ad5348926372b5613c039b2df73c9c703ec7f
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index f6da0bb84be0..6d02c1ba6230 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -24,7 +24,7 @@ It is expected that each meta-attribute is one of the following:
 
 ### `description` {#var-meta-description}
 
-A short (one-line) description of the package. This is shown by `nix-env -q --description` and also on the Nixpkgs release pages.
+A short (one-line) description of the package. This is displayed on the [NixOS search page](https://search.nixos.org/packages?show=hello) as well as the Nixpkgs release pages.
 
 Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package --- just describe what it does.
 
