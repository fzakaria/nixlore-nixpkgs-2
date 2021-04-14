From: "Ajeet D'Souza" <98ajeet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Wed, 14 Apr 2021 19:52:52 +0000
Message-ID: <119453.patch.c7be014476d0@nixpkgs.nixlore.dev>
In-Reply-To: <119453@nixpkgs.nixlore.dev>
References: <119453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119453/commits/c7be014476d0c58ceebd791361571d7f7fdddac0
X-GitHub-Login: ajeetdsouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zoxide/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
index 36f2cbda81b6..05fe94e1f0cd 100644
--- a/pkgs/tools/misc/zoxide/default.nix
+++ b/pkgs/tools/misc/zoxide/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , rustPlatform
 , withFzf ? true
+, fzf
 , libiconv
 }:
 
