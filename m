From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/radicale: mention removal of home directory in release notes
Date: Fri, 04 Jun 2021 01:16:24 +0000
Message-ID: <125596.patch.fdec48858e69@nixpkgs.nixlore.dev>
In-Reply-To: <125596@nixpkgs.nixlore.dev>
References: <125596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125596/commits/fdec48858e6995320882b1df4813058d1000aa79
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2105.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
index b0e4f923f066..97e90ba72e38 100644
--- a/nixos/doc/manual/release-notes/rl-2105.xml
+++ b/nixos/doc/manual/release-notes/rl-2105.xml
@@ -790,6 +790,9 @@ environment.systemPackages = [
      <literal>filesystem_folder</literal> has to be added to
      <option>systemd.services.radicale.serviceConfig.ReadWritePaths</option> if
      the deprecated <option>services.radicale.config</option> is used.
+     The <literal>radicale</literal> user has no <option>home</option> anymore
+     but you can manually set
+     <programlisting>users.users.radicale.home = "/var/lib/radicale";</programlisting>
     </para>
    </listitem>
    <listitem>
