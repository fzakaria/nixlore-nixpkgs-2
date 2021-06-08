From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 389-base: Add CVE-2021-3514
Date: Tue, 08 Jun 2021 12:02:31 +0000
Message-ID: <126200.patch.f391b04e182d@nixpkgs.nixlore.dev>
In-Reply-To: <126200@nixpkgs.nixlore.dev>
References: <126200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126200/commits/f391b04e182dc2e10d13d3f2897d68d55273f073
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb7a3e1086debb3c47f0881724caccaa1a82642c)
---
 pkgs/servers/ldap/389/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index 8de4c471e22a..27a73089add8 100644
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
