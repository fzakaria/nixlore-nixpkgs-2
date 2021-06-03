From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/test-driver: mention drawback
Date: Thu, 03 Jun 2021 09:49:25 +0000
Message-ID: <125475.patch.5ed752dd354b@nixpkgs.nixlore.dev>
In-Reply-To: <125475@nixpkgs.nixlore.dev>
References: <125475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125475/commits/5ed752dd354b38d7c99e827fc24058158c246798
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 287144273162acd869f514f7770a3daae4649d37)
---
 nixos/doc/manual/development/writing-nixos-tests.xml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
index c29f2b01064c..32321deeddf9 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.xml
+++ b/nixos/doc/manual/development/writing-nixos-tests.xml
@@ -444,6 +444,7 @@ machine.systemctl("list-jobs --no-pager", "any-user") # spawns a shell for `any-
      <para>
       Allows you to directly interact with the guest shell.
       This should only be used during test development, not in production tests.
+      Killing the interactive session with <literal>Ctrl-d</literal> or <literal>Ctrl-c</literal> also ends the guest session.
      </para>
     </listitem>
    </varlistentry>
