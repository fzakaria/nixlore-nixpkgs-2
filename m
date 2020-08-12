From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] saml2aws: enable checks
Date: Wed, 12 Aug 2020 11:57:54 +0000
Message-ID: <95251.patch.cf7cca6606c5@nixpkgs.nixlore.dev>
In-Reply-To: <95251@nixpkgs.nixlore.dev>
References: <95251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95251/commits/cf7cca6606c570c9c8c89739bf069dde044eec7e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/saml2aws/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
index fc52662e536f..1932543a60ea 100644
--- a/pkgs/tools/security/saml2aws/default.nix
+++ b/pkgs/tools/security/saml2aws/default.nix
@@ -14,8 +14,6 @@ buildGoModule rec {
   runVend = true;
   vendorSha256 = "1w7vnpv36lhxpaljdhslbckkr7p81nzc91a0503wk8nrrc4ljsyy";
 
-  doCheck = false;
-
   subPackages = [ "." "cmd/saml2aws" ];
 
   buildFlagsArray = ''
