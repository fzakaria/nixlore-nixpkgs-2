From: "Colton J. McCurdy" <mccurdyc22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update installing-from-other-distro.section.md
Date: Thu, 05 May 2022 11:50:37 +0000
Message-ID: <171652.patch.594aac25ea0c@nixpkgs.nixlore.dev>
In-Reply-To: <171652@nixpkgs.nixlore.dev>
References: <171652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171652/commits/594aac25ea0c4247b76f2400d1620150dbab9b0e
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/installation/installing-from-other-distro.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index d9060eb89c37..fa8806f791d5 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -177,7 +177,7 @@ The first steps to all these are the same:
     was probably single user):
 
     ```ShellSession
-    $ sudo chown -R 0.0 /nix
+    $ sudo chown -R 0:0 /nix
     ```
 
 1.  Set up the `/etc/NIXOS` and `/etc/NIXOS_LUSTRATE` files:
