From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/asf-search/default.nix
Date: Mon, 31 Jan 2022 10:48:27 +0000
Message-ID: <157504.patch.24d5d20f89fd@nixpkgs.nixlore.dev>
In-Reply-To: <157504@nixpkgs.nixlore.dev>
References: <157504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157504/commits/24d5d20f89fdfd0fe88357ac7c96213743d63a16
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/asf-search/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index 04330395ea2a..1102a8474f40 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -6,7 +6,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "asfadmin";
-    repo = "Discovery-${pname}";
+    repo = "Discovery-asf_search";
     rev = "v${version}";
     sha256 = "1jzah2l1db1p2mv59w9qf0x3a9hk6s5rzy0jnp2smsddvyxfwcyn";
   };
