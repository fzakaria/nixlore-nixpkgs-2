From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chromium: init at 100.0.4896.127 (darwin)
Date: Wed, 02 Mar 2022 01:45:05 +0000
Message-ID: <162436.patch.531ee49236b9@nixpkgs.nixlore.dev>
In-Reply-To: <162436@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436/commits/531ee49236b91380d18081444f45e14ecc446754
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2022/04/stable-channel-update-for-desktop_14.html

This update includes 2 security fixes. Google is aware that an exploit
for CVE-2022-1364 exists in the wild.

CVEs:
CVE-2022-1364
---
 .../networking/browsers/chromium/upstream-info.json             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index 3d27f5b2f4cc..fcda775fbf90 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -1,5 +1,7 @@
 {
   "stable": {
+    "version_darwin": "100.0.4896.127",
+    "sha256_darwin": "02q8iw2d3cj0frmnq6w9p120a84ahl2pcxkigbvrra6csb44jwvc",
     "version": "100.0.4896.127",
     "sha256": "0kgq38dy9mjyc44556i9gxhlsgd7dfvv1xi1ibk92b4p7i2y6427",
     "sha256bin64": "0mm6lix14bf4ca440dyccnq54z0qvn5c886ghfyzy2q0bqzbq4nh",
