From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-synapse: fix link to install instructions
Date: Tue, 06 Sep 2022 10:09:59 +0000
Message-ID: <189989.patch.df0770093eec@nixpkgs.nixlore.dev>
In-Reply-To: <189989@nixpkgs.nixlore.dev>
References: <189989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189989/commits/df0770093eec5670dc63e03949491d995ffbe239
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/synapse.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/synapse.xml b/nixos/modules/services/matrix/synapse.xml
index 65bc53d33ac3..40ad72173a53 100644
--- a/nixos/modules/services/matrix/synapse.xml
+++ b/nixos/modules/services/matrix/synapse.xml
@@ -30,7 +30,7 @@
    synapse server for the <literal>example.org</literal> domain, served from
    the host <literal>myhostname.example.org</literal>. For more information,
    please refer to the
-   <link xlink:href="https://github.com/matrix-org/synapse#synapse-installation">
+   <link xlink:href="https://matrix-org.github.io/synapse/latest/setup/installation.html">
    installation instructions of Synapse </link>.
 <programlisting>
 { pkgs, lib, config, ... }:
