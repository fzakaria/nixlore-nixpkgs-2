From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/83] snmpen: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:34 +0000
Message-ID: <601939.patch.59837c070553@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/59837c0705531cde9fc9cef1e84d95d8a950f9bf
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I1cfe814f3f2df6ba70827823b905cb876a6a6964
---
 pkgs/by-name/sn/snmpen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sn/snmpen/package.nix b/pkgs/by-name/sn/snmpen/package.nix
index d381c25dc940..2e239b865db6 100644
--- a/pkgs/by-name/sn/snmpen/package.nix
+++ b/pkgs/by-name/sn/snmpen/package.nix
@@ -34,8 +34,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "snmpen" ];
 
-  doInstallCheck = true;
-
   meta = {
     description = "SNMP Enumeration tool";
     homepage = "https://github.com/affolter-engineering/snmpen";
