From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ldap: add missing types
Date: Tue, 20 Oct 2020 23:52:09 +0000
Message-ID: <101224.patch.a1acbfbfcb8c@nixpkgs.nixlore.dev>
In-Reply-To: <101224@nixpkgs.nixlore.dev>
References: <101224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101224/commits/a1acbfbfcb8cb81f0172ff543013793a4f6d492a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldap.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index 98ebb5f7004f..943a2434617e 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -78,11 +78,13 @@ in
       };
 
       server = mkOption {
+        type = types.str;
         example = "ldap://ldap.example.org/";
         description = "The URL of the LDAP server.";
       };
 
       base = mkOption {
+        type = types.str;
         example = "dc=example,dc=org";
         description = "The distinguished name of the search base.";
       };
