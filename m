From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/83] awsebcli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:47 +0000
Message-ID: <601939.patch.af7bdeb530bc@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/af7bdeb530bc1dde20302af1b463a2fcf6652149
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I4b3d12f80548b09c3e07dfa5e4944f836a6a6964
---
 pkgs/by-name/aw/awsebcli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 4a15e16ae375..b9d632fde618 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -29,7 +29,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "awsebcli";
   version = "3.27.7";
   pyproject = true;
-  doInstallCheck = true;
 
   src = fetchFromGitHub {
     owner = "aws";
