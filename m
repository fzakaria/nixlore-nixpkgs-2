From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/38] nixos/doc/writing-nixos-tests: Clarify working directory
Date: Fri, 16 Sep 2022 18:45:07 +0000
Message-ID: <191540.patch.b2caf7965c0b@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/b2caf7965c0ba5526956ad05d340168a77fd799e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: christian-burger <christian@krikkel.de>
---
 nixos/doc/manual/development/writing-nixos-tests.section.md      | 1 +
 .../manual/from_md/development/writing-nixos-tests.section.xml   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 043da45d517f..f6f6c960b071 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -60,6 +60,7 @@ Overrides can be added by defining an anonymous module in `all-tests.nix`.
 You can run a test with attribute name `mytest` in `nixos/tests/all-tests.nix` by invoking:
 
 ```shell
+cd /my/git/clone/of/nixpkgs
 nix-build -A nixosTests.mytest
 ```
 
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index ed6662f637fc..c5343f0a711f 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -77,6 +77,7 @@
         in <literal>nixos/tests/all-tests.nix</literal> by invoking:
       </para>
       <programlisting>
+cd /my/git/clone/of/nixpkgs
 nix-build -A nixosTests.mytest
 </programlisting>
     </section>
