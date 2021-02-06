From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/nixos-rebuild(8): add Nix --impure option to summary
Date: Sat, 06 Feb 2021 11:11:57 +0000
Message-ID: <112128.patch.d36ad04fec43@nixpkgs.nixlore.dev>
In-Reply-To: <112128@nixpkgs.nixlore.dev>
References: <112128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112128/commits/d36ad04fec43eb5a3ea5ae6e8c45e1ddc029c8d3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ad3041918cdde96ddda60fc0950a13c7d48f954)
Backport of #99038
---
 nixos/doc/manual/man-nixos-rebuild.xml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index 7dab5c69dfb5..00a86afbafc8 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -110,6 +110,11 @@
      <arg choice='plain'><option>-v</option></arg>
     </group>
    </arg>
+   <arg>
+    <group choice='req'>
+     <arg choice='plain'><option>--impure</option></arg>
+    </group>
+   </arg>
    <arg>
     <group choice='req'>
      <arg choice='plain'><option>--max-jobs</option></arg>
@@ -542,7 +547,7 @@
    In addition, <command>nixos-rebuild</command> accepts various Nix-related
    flags, including <option>--max-jobs</option> / <option>-j</option>,
    <option>--show-trace</option>, <option>--keep-failed</option>,
-   <option>--keep-going</option> and <option>--verbose</option> /
+   <option>--keep-going</option>, <option>--impure</option>, and <option>--verbose</option> /
    <option>-v</option>. See the Nix manual for details.
   </para>
  </refsection>
