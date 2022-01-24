From: "Tyler O'Connell" <9032279+tyleroconnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urlwatch: add jq
Date: Mon, 24 Jan 2022 18:03:14 +0000
Message-ID: <156569.patch.1f52c3736ff8@nixpkgs.nixlore.dev>
In-Reply-To: <156569@nixpkgs.nixlore.dev>
References: <156569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156569/commits/1f52c3736ff8f1b3272bd08cf36a2caee37ba606
X-GitHub-Login: tyleroconnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/urlwatch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
index 705b2397c6ac..46093f2c5b94 100644
--- a/pkgs/tools/networking/urlwatch/default.nix
+++ b/pkgs/tools/networking/urlwatch/default.nix
@@ -17,6 +17,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [
     appdirs
     cssselect
+    jq
     keyring
     lxml
     markdown2
