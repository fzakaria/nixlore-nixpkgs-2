From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ldapmonitor: add changelog to meta
Date: Sat, 14 Jan 2023 10:54:12 +0000
Message-ID: <210679.patch.0c5c934596bc@nixpkgs.nixlore.dev>
In-Reply-To: <210679@nixpkgs.nixlore.dev>
References: <210679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210679/commits/0c5c934596bc5aea590016b77be51ca451e396fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ldapmonitor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/ldapmonitor/default.nix b/pkgs/tools/security/ldapmonitor/default.nix
index 55c314c52c33..51295d2841a9 100644
--- a/pkgs/tools/security/ldapmonitor/default.nix
+++ b/pkgs/tools/security/ldapmonitor/default.nix
@@ -34,6 +34,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to monitor creation, deletion and changes to LDAP objects";
     homepage = "https://github.com/p0dalirius/LDAPmonitor";
+    changelog = "https://github.com/p0dalirius/LDAPmonitor/releases/tag/${version}";
     license = with licenses; [ gpl3Only ];
     maintainers = with maintainers; [ fab ];
   };
