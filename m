From: "divanorama" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/build-support/setup-hooks/breakpoint-hook.sh
Date: Sun, 23 Jan 2022 09:59:56 +0000
Message-ID: <156287.patch.9f54d00fe2a3@nixpkgs.nixlore.dev>
In-Reply-To: <156287@nixpkgs.nixlore.dev>
References: <156287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156287/commits/9f54d00fe2a37726a030ab7762232798948d83c2
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/breakpoint-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/breakpoint-hook.sh b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
index 242046140922..6e3e45be6f8b 100644
--- a/pkgs/build-support/setup-hooks/breakpoint-hook.sh
+++ b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
@@ -4,7 +4,7 @@ breakpointHook() {
 
     echo -e "${red}build failed in ${curPhase} with exit code ${exitCode}${no_color}"
     printf "To attach install cntr and run the following command as root:\n\n"
-    echo '   cntr attach -t command cntr-${out}'
+    echo "   cntr attach -t command cntr-${out}"
     echo 'See more info on cntr at https://github.com/Mic92/cntr#usage'
     sh -c "while true; do sleep 99999999; done"
 }
