From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: Fix invalid link reference in release notes
Date: Sun, 05 Jul 2020 16:22:43 +0000
Message-ID: <92350.patch.de00fa10414d@nixpkgs.nixlore.dev>
In-Reply-To: <92350@nixpkgs.nixlore.dev>
References: <92350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92350/commits/de00fa10414db552fd9061de0add1f8330c5cd12
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2009.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index a28ce4721fef..93238a5233fa 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -684,7 +684,7 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
    </listitem>
    <listitem>
     <para>
-     The <link linkend="opt-nix.buildMachine">nix.buildMachine</link> option is now type-checked.
+     The <link linkend="opt-nix.buildMachines">nix.buildMachines</link> option is now type-checked.
      There are no functional changes, however this may require updating some configurations to use correct types for all attributes.
     </para>
    </listitem>
