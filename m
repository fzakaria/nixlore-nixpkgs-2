From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] nixos/documentation: clarifying shellPkgs outputs usage
Date: Mon, 25 Jan 2021 12:11:03 +0000
Message-ID: <110762.patch.112c75646f75@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/112c75646f75c980ea08427a2e314414d8c22be6
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/shell.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/languages-frameworks/shell.section.md b/doc/languages-frameworks/shell.section.md
index 850c721de6b5..6317cca9396d 100644
--- a/doc/languages-frameworks/shell.section.md
+++ b/doc/languages-frameworks/shell.section.md
@@ -8,4 +8,6 @@ Those need to have extra outputs called `${shell}_${phase}` where:
 * * `loginShellInit` if the code is meant to be included in the login shell initialization.
 * * `promptInit` if the codeis needed to initialize the shell prompt.
 
+Then you need to put the script to be sourced in such output (not a subdirectory).
+
 Then, nixos users can add those packages to their shell initialization by adding them to `environment.shellPkgs` option.
