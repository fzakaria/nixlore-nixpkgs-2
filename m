From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra_4: 4.1.0 -> 4.1.2
Date: Tue, 13 Jun 2023 07:37:58 +0000
Message-ID: <237505.patch.bdcf0921e2cf@nixpkgs.nixlore.dev>
In-Reply-To: <237505@nixpkgs.nixlore.dev>
References: <237505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237505/commits/bdcf0921e2cf7f9f8636cd92c3cb6c3b88c3ab68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-30601.

https://lists.apache.org/thread/f74p9jdhmmp7vtrqd8lgm8bq3dhxl8vn

Changelog:
https://github.com/apache/cassandra/blob/cassandra-4.1.2/CHANGES.txt
(cherry picked from commit ec238a4f39678fe86a17cafbc3472317466d34ff)
---
 pkgs/servers/nosql/cassandra/4.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/4.json b/pkgs/servers/nosql/cassandra/4.json
index cf13954ad863..c200c867bfe2 100644
--- a/pkgs/servers/nosql/cassandra/4.json
+++ b/pkgs/servers/nosql/cassandra/4.json
@@ -1,4 +1,4 @@
 {
-  "version": "4.1.0",
-  "sha256": "1bh7srvdah5jvs9wrs0z9s341ix8895z0jvci2bv4bp3m7s6xzg4"
+  "version": "4.1.2",
+  "sha256": "003p0985fr3l09qpw44rhys3dp9zl2bl46vasix18p2cxq0j8sw5"
 }
