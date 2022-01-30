From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] editorconfig: remove updatewalker
Date: Sun, 30 Jan 2022 22:13:35 +0000
Message-ID: <157452.patch.325d6de92452@nixpkgs.nixlore.dev>
In-Reply-To: <157452@nixpkgs.nixlore.dev>
References: <157452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157452/commits/325d6de924522ed795ee7fb1e09c2099a8f855b3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index b780def5d11e..532bb4824340 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -67,10 +67,6 @@ indent_style = unset
 insert_final_newline = unset
 trim_trailing_whitespace = unset
 
-[pkgs/build-support/upstream-updater/**]
-indent_style = unset
-trim_trailing_whitespace = unset
-
 [pkgs/development/compilers/elm/registry.dat]
 end_of_line = unset
 insert_final_newline = unset
