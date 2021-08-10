From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] disfetch: change owner username
Date: Tue, 10 Aug 2021 13:24:31 +0000
Message-ID: <133377.patch.3f3420b24033@nixpkgs.nixlore.dev>
In-Reply-To: <133377@nixpkgs.nixlore.dev>
References: <133377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133377/commits/3f3420b24033e29ded0483547f79f52586791e8a
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing due to my new username
---
 pkgs/tools/misc/disfetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
index 8ad6ba00c8c4..321b88db6538 100644
--- a/pkgs/tools/misc/disfetch/default.nix
+++ b/pkgs/tools/misc/disfetch/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   version = "2.9";
 
   src = fetchFromGitHub {
-    owner = "llathasa-veleth";
+    owner = "q60";
     repo = "disfetch";
     rev = version;
     sha256 = "sha256-dmDDO1DcDMGWtQtIQncOjSc114tL5QH1Jaq1n4vAe5M=";
