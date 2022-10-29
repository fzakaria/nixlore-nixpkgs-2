From: "jo!" <me@j0.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] paper-note: fix, file now editorconfig compliant
Date: Sat, 29 Oct 2022 01:12:10 +0000
Message-ID: <198370.patch.1887b5e04867@nixpkgs.nixlore.dev>
In-Reply-To: <198370@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370/commits/1887b5e04867dda539a6a7ba7b9bddb6f747c647
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paper-note/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index 6530c3f80069..f13fbc8829ab 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -55,4 +55,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ j0lol ];
   };
-}
\ No newline at end of file
+}
