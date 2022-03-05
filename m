From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix download due to typo
Date: Sat, 05 Mar 2022 08:55:07 +0000
Message-ID: <162867.patch.ff5975338afd@nixpkgs.nixlore.dev>
In-Reply-To: <162867@nixpkgs.nixlore.dev>
References: <162867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162867/commits/ff5975338afddaac7219ed5b7994ba01718ca3af
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressed in commit 05aa1711f (PR #162680)
---
 .../networking/browsers/chromium/upstream-info.json             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index 9fdb482c4634..f59cee7bab09 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -1,6 +1,6 @@
 {
   "stable": {
-    "version": "99.0.4844.52",
+    "version": "99.0.4844.51",
     "sha256": "1qxsn8zvvvsnn0k7nn606rhaial8ikrlfh175msqpp50xibjxicp",
     "sha256bin64": "04kqfppa88g2q54vp53avyyhqzrxljz49p4wqk76kq7fz2rm94x1",
     "deps": {
