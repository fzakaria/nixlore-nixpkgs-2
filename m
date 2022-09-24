From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] typo
Date: Sat, 24 Sep 2022 04:30:59 +0000
Message-ID: <192694.patch.e318c4a707dc@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694/commits/e318c4a707dccac6ddc716eff71d07ea2585d43f
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 2ff22543ae22..0ee31bc911da 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1430,7 +1430,7 @@ Whenever the wrapper is executed, it sends the unwrapped compile command to a ru
 The client server architecture is required to handle parallel builds.
 
 
-The `mini-compile-commands.wrap` function takes a nixpkgs standard environment, and returns a new standard environment with the `mini_compile_commands_client.py` insert into the compiler wrapper as a post wrapper hook.
+The `mini-compile-commands.wrap` function takes a nixpkgs standard environment, and returns a new standard environment with the `mini_compile_commands_client.py` insert into the compiler wrapper as a post wrapper hook and `mini_compile_commands_server.py` in scope.
 
 For example, in the environment
 
