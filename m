From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/wait-ofborg.yml: 260 -> 360
Date: Wed, 29 Jul 2020 01:42:38 +0000
Message-ID: <94121.patch.e0742ab146c4@nixpkgs.nixlore.dev>
In-Reply-To: <94121@nixpkgs.nixlore.dev>
References: <94121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94121/commits/e0742ab146c4d7d324a5bac7efc1eefdf44115e1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/wait-ofborg.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/wait-ofborg.yml b/.github/workflows/wait-ofborg.yml
index 0b0b3a6f1ff0..35c58b2e9120 100644
--- a/.github/workflows/wait-ofborg.yml
+++ b/.github/workflows/wait-ofborg.yml
@@ -9,7 +9,7 @@ jobs:
       run: |
         # wait for ~30min...
         # ..in future a better fix would be to make ofborg mark CI as pending right away.
-        for i in $(seq 260); do
+        for i in $(seq 360); do
           res=$(curl --silent \
             -H "Accept: application/vnd.github.antiope-preview+json" \
             -H "Authorization: token ${GITHUB_TOKEN}" \
