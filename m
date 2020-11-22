From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rage: 0.4.0 -> 0.5.0
Date: Sun, 22 Nov 2020 21:19:55 +0000
Message-ID: <104633.patch.555bc1676468@nixpkgs.nixlore.dev>
In-Reply-To: <104633@nixpkgs.nixlore.dev>
References: <104633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104633/commits/555bc16764681e202f472c80898c6d28b7ec1b69
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/str4d/rage/releases/tag/v0.5.0
---
 pkgs/tools/security/rage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/rage/default.nix b/pkgs/tools/security/rage/default.nix
index 26ae27dff6b2..0e4f74f8d8ad 100644
--- a/pkgs/tools/security/rage/default.nix
+++ b/pkgs/tools/security/rage/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rage";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "str4d";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1wwndzy4xxbar9r67z8g7pp0s1xsxk5xaarh4h6hc0kh411zglrq";
+    sha256 = "0iw4xmj97zsdhi4zbqdynr5bhz8bcpb2c7ckwhg2mhfzql1dy82x";
   };
 
-  cargoSha256 = "08njl8irkqkfxj54pz4sx3l9aqb40h10wxb82zza52pqd4zapgn6";
+  cargoSha256 = "0av51ar6r16bl9rwfqay4i91kn3pvrwzxs99zg1hh34f2z7zkyhq";
 
   nativeBuildInputs = [ installShellFiles ];
 
