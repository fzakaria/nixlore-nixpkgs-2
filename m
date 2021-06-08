From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 389-base: Add CVE-2021-3514
Date: Tue, 08 Jun 2021 12:02:42 +0000
Message-ID: <126201.patch.f62e77fa4368@nixpkgs.nixlore.dev>
In-Reply-To: <126201@nixpkgs.nixlore.dev>
References: <126201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126201/commits/f62e77fa43680a99af961159337d060ff51d681e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb7a3e1086debb3c47f0881724caccaa1a82642c)
---
 pkgs/servers/ldap/389/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index db9041574fca..4387542e5af0 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -65,5 +65,8 @@ stdenv.mkDerivation rec {
     description = "Enterprise-class Open Source LDAP server for Linux";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
+    knownVulnerabilities = [
+      "CVE-2021-3514" # https://nvd.nist.gov/vuln/detail/CVE-2021-3514
+    ];
   };
 }
