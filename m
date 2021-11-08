From: "Bas van Dijk" <bas@van.dijk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] djbdns: add newline to softlimit.patch
Date: Mon, 08 Nov 2021 17:34:05 +0000
Message-ID: <145093.patch.ce0625d98114@nixpkgs.nixlore.dev>
In-Reply-To: <145093@nixpkgs.nixlore.dev>
References: <145093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145093/commits/ce0625d981146b5beee99e043dbe74b1832b952e
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/djbdns/softlimit.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/djbdns/softlimit.patch b/pkgs/tools/networking/djbdns/softlimit.patch
index 27ac7805a8c5..68598703ef43 100644
--- a/pkgs/tools/networking/djbdns/softlimit.patch
+++ b/pkgs/tools/networking/djbdns/softlimit.patch
@@ -9,4 +9,4 @@ diff -Naur a/tinydns-conf.c b/tinydns-conf.c
 +  outs(" envdir ./env softlimit -d4500000 ");
    outs(auto_home); outs("/bin/tinydns\n");
    finish();
-   perm(0755);
\ No newline at end of file
+   perm(0755);
