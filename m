From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libnetfilter_queue: extend meta
Date: Fri, 08 Oct 2021 15:48:11 +0000
Message-ID: <140994.patch.c56f8129f79d@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/c56f8129f79d9f029214fce0ee43a394291a2da5
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnetfilter_queue/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libnetfilter_queue/default.nix b/pkgs/development/libraries/libnetfilter_queue/default.nix
index d1783289965e..dddb729194a5 100644
--- a/pkgs/development/libraries/libnetfilter_queue/default.nix
+++ b/pkgs/development/libraries/libnetfilter_queue/default.nix
@@ -17,5 +17,11 @@ stdenv.mkDerivation rec {
     description = "Userspace API to packets queued by the kernel packet filter";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    longDescription = ''
+       libnetfilter_queue is a userspace library providing an API to packets that have been queued by the kernel packet filter
+       It is is part of a system that deprecates the old ip_queue / libipq mechanism.
+
+       libnetfilter_queue has been previously known as libnfnetlink_queue.
+    '';
   };
 }
