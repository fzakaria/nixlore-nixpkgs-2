From: "Sania" <103497280+tksldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix build failure
Date: Tue, 28 Feb 2023 18:02:58 +0000
Message-ID: <218847.patch.588c51a5dc34@nixpkgs.nixlore.dev>
In-Reply-To: <218847@nixpkgs.nixlore.dev>
References: <218847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218847/commits/588c51a5dc3437bb4b3efd2ecd979de488068373
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/CVE-2023-23916.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/CVE-2023-23916.patch b/pkgs/tools/networking/curl/CVE-2023-23916.patch
index 4db318a8660c..911936a98dbf 100644
--- a/pkgs/tools/networking/curl/CVE-2023-23916.patch
+++ b/pkgs/tools/networking/curl/CVE-2023-23916.patch
@@ -55,7 +55,7 @@ index 533325d98f03c..762c41ca24760 100644
 @@ -68,6 +68,7 @@ test380 test381 test383 test384 test385 test386 test387 test388 test389 \
  test390 test391 test392 test393 test394 test395 test396 test397 test398 \
  test399 test400 test401 test402 test403 test404 test405 test406 test407 \
- test408 test409 test410 test411 test412 test413 test414 test415 \
+ test408 test409 test410 test411 test412 test413 test414 test415 test416 \
 +test418 \
  \
  test430 test431 test432 test433 test434 test435 test436 \
