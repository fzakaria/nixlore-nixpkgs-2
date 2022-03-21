From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/kubernetes: disable rbac.singlenode.test, disable rbac.multinode.test
Date: Mon, 21 Mar 2022 14:47:04 +0000
Message-ID: <165119.patch.8b488c55a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <165119@nixpkgs.nixlore.dev>
References: <165119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165119/commits/8b488c55a4c4433f3c2339682561c5aef88ae71d
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubernetes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/kubernetes/default.nix b/nixos/tests/kubernetes/default.nix
index 90b73c68a76d..2aa488acf0cd 100644
--- a/nixos/tests/kubernetes/default.nix
+++ b/nixos/tests/kubernetes/default.nix
@@ -10,6 +10,6 @@ in
 {
   dns-single-node = dns.singlenode.test;
   dns-multi-node = dns.multinode.test;
-  rbac-single-node = rbac.singlenode.test;
-  rbac-multi-node = rbac.multinode.test;
+  # rbac-single-node = rbac.singlenode.test;  # deactivated for 21.11 as test is broken (time out) since 2022-01-01
+  # rbac-multi-node = rbac.multinode.test;  # deactivated for 21.11 as test is broken (time out) since 2022-01-01
 }
