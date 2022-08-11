From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] linux/hardened/patches/5.18: 5.18.15-hardened1 -> 5.18.16-hardened1
Date: Thu, 11 Aug 2022 17:18:35 +0000
Message-ID: <186129.patch.9c6a0fbf894a@nixpkgs.nixlore.dev>
In-Reply-To: <186129@nixpkgs.nixlore.dev>
References: <186129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186129/commits/9c6a0fbf894a818037a8bd6ee6578043ce66109a
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 4a79f30ef23f..ad6ad9069fd0 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -42,12 +42,12 @@
     "5.18": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.18.15-hardened1.patch",
-            "sha256": "0ir6k4d9mx4skyhxjin2hn237kl3qh6cl0kmjqkqyxkm83k12kln",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.18.15-hardened1/linux-hardened-5.18.15-hardened1.patch"
+            "name": "linux-hardened-5.18.16-hardened1.patch",
+            "sha256": "0f24p9m4wbmh99iwa2cf4d7q33qcpvazzn60ngm6mpa3vynm4lx3",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.18.16-hardened1/linux-hardened-5.18.16-hardened1.patch"
         },
-        "sha256": "0g5yvhq7rmkzvfl4w50l7bg56a20insvg4s4nvgnk2iqvkmlz039",
-        "version": "5.18.15"
+        "sha256": "1khi1npn8d8jimwdy8bf3r7l780mxdmvk5azdv419pk33qjqdxgi",
+        "version": "5.18.16"
     },
     "5.4": {
         "patch": {
