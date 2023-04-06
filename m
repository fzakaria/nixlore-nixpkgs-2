From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipa: avoid use of aliases
Date: Thu, 06 Apr 2023 08:17:34 +0000
Message-ID: <224967.patch.e6be63bec2f2@nixpkgs.nixlore.dev>
In-Reply-To: <224967@nixpkgs.nixlore.dev>
References: <224967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224967/commits/e6be63bec2f2ae5269a8ef6c67111efcc912f90c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/freeipa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
index c08eb86e6dc1..5e705bda2cbd 100644
--- a/pkgs/os-specific/linux/freeipa/default.nix
+++ b/pkgs/os-specific/linux/freeipa/default.nix
@@ -41,7 +41,7 @@ let
   pythonInputs = with python3.pkgs; [
     six
     python-ldap
-    dns
+    dnspython
     netaddr
     netifaces
     gssapi
@@ -52,7 +52,7 @@ let
     lxml
     dbus-python
     cryptography
-    memcached
+    python-memcached
     qrcode
     pyusb
     yubico
