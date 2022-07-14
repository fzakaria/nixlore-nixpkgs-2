From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/misc/label.nix
Date: Thu, 14 Jul 2022 14:21:31 +0000
Message-ID: <181479.patch.00ef6b2e825e@nixpkgs.nixlore.dev>
In-Reply-To: <181479@nixpkgs.nixlore.dev>
References: <181479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181479/commits/00ef6b2e825e4c73992c979a8d5f632c374312d8
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/label.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/misc/label.nix b/nixos/modules/misc/label.nix
index 4e01d722adbd..b97cbaa26304 100644
--- a/nixos/modules/misc/label.nix
+++ b/nixos/modules/misc/label.nix
@@ -19,9 +19,8 @@ in
         If you ever wanted to influence the labels in your GRUB menu,
         this is the option for you.
 
-        It can't be any text, so it's expected to have only letters, numbers
-        and the following symbols: <literal>:</literal>, <literal>_</literal>,
-        <literal>.</literal> and <literal>-</literal>.
+        It can only contain letters, numbers and the following symbols:
+        <literal>:</literal>, <literal>_</literal>, <literal>.</literal> and <literal>-</literal>.
 
         The default is <option>system.nixos.tags</option> separated by
         "-" + "-" + <envar>NIXOS_LABEL_VERSION</envar> environment
