From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/83] gtk-doc: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:46 +0000
Message-ID: <601939.patch.704f353b00fb@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/704f353b00fb8fbd6e0c4d7fba75339744987e50
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5ebe2a341759829ad8173260fe20bb806a6a6964
---
 pkgs/by-name/gt/gtk-doc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtk-doc/package.nix b/pkgs/by-name/gt/gtk-doc/package.nix
index 542ea8b19a3b..3c408ce2bae2 100644
--- a/pkgs/by-name/gt/gtk-doc/package.nix
+++ b/pkgs/by-name/gt/gtk-doc/package.nix
@@ -70,7 +70,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   doCheck = false; # requires a lot of stuff
-  doInstallCheck = false; # fails
 
   postFixup = ''
     # Do not propagate Python
