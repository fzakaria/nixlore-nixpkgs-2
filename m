From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] headphones: use other format
Date: Sun, 25 Sep 2022 18:41:38 +0000
Message-ID: <192923.patch.99e2cf4e9486@nixpkgs.nixlore.dev>
In-Reply-To: <192923@nixpkgs.nixlore.dev>
References: <192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192923/commits/99e2cf4e9486607c9f392c0fd9b3e9110cf713dc
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/headphones/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
index f39390f5ea92..9ebf04b80bdd 100644
--- a/pkgs/servers/headphones/default.nix
+++ b/pkgs/servers/headphones/default.nix
@@ -3,6 +3,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "headphones";
   version = "0.6.0-beta.5";
+  format = "other";
 
   src = fetchFromGitHub {
     owner = "rembo10";
