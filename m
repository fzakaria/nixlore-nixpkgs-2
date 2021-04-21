From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/sozu: add description to `optional`
Date: Wed, 21 Apr 2021 00:33:45 +0000
Message-ID: <120010.patch.c8fe7dd34af9@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010/commits/c8fe7dd34af9d3be7d28664fae0a770bc4e0bccf
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sozu.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
index 3a8fc14f862c..105eb56e3e5c 100644
--- a/nixos/modules/services/networking/sozu.nix
+++ b/nixos/modules/services/networking/sozu.nix
@@ -27,7 +27,7 @@ in
     global = mkOption {
       default = {};
       description = ''
-        Settings that will be parsed into Sozu's <literal>config.toml</literal>.
+        Global settings that will be parsed into Sozu's <literal>config.toml</literal>.
         Documentation <link xlink:href="https://github.com/sozu-proxy/sozu/blob/master/doc/configure.md">here</link>.
       '';
       type = types.submodule {
@@ -261,6 +261,11 @@ in
     };
 
     optional = mkOption {
+      description = ''
+        Optional settings that will be parsed into Sozu's <literal>config.toml</literal>.
+        Documentation <link xlink:href="https://github.com/sozu-proxy/sozu/blob/master/doc/configure.md">here</link>.
+        Also see example.
+      '';
       default = {};
       example = {
         listeners = [
