From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: update stale fn name s/copy_file_from_host/copy_from_host/
Date: Sun, 31 May 2020 04:33:41 +0000
Message-ID: <89238.patch.f3c8acc0bba7@nixpkgs.nixlore.dev>
In-Reply-To: <89238@nixpkgs.nixlore.dev>
References: <89238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89238/commits/f3c8acc0bba76d248ec335ed43f7ae4d366c62c2
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was renamed in the Perl -> Python test driver migration.
---
 nixos/doc/manual/development/writing-nixos-tests.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
index e5a887c18c77..150bea8c2d86 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.xml
+++ b/nixos/doc/manual/development/writing-nixos-tests.xml
@@ -373,7 +373,7 @@ start_all()
    </varlistentry>
    <varlistentry>
     <term>
-     <methodname>copy_file_from_host</methodname>
+     <methodname>copy_from_host</methodname>
     </term>
     <listitem>
      <para>
