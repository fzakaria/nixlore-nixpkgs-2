From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/trafficserver: address CVE-2022-47184 in default ip_allow config
Date: Sun, 23 Jul 2023 21:44:08 +0000
Message-ID: <245103.patch.d7999d96c333@nixpkgs.nixlore.dev>
In-Reply-To: <245103@nixpkgs.nixlore.dev>
References: <245103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245103/commits/d7999d96c333f82e77a79d6085dbd5f84b4de194
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/trafficserver/ip_allow.json        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/trafficserver/ip_allow.json b/nixos/modules/services/web-servers/trafficserver/ip_allow.json
index fc2db8037286..b73276202a63 100644
--- a/nixos/modules/services/web-servers/trafficserver/ip_allow.json
+++ b/nixos/modules/services/web-servers/trafficserver/ip_allow.json
@@ -19,7 +19,8 @@
       "methods": [
         "PURGE",
         "PUSH",
-        "DELETE"
+        "DELETE",
+        "TRACE"
       ]
     },
     {
@@ -29,7 +30,8 @@
       "methods": [
         "PURGE",
         "PUSH",
-        "DELETE"
+        "DELETE",
+        "TRACE"
       ]
     }
   ]
