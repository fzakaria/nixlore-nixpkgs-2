From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/nebula: Add final newline to module and test
Date: Mon, 01 Feb 2021 02:49:20 +0000
Message-ID: <111518.patch.002fe4f19dcf@nixpkgs.nixlore.dev>
In-Reply-To: <111518@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518/commits/002fe4f19dcf14993dd850be100865b63bc97b80
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 2 +-
 nixos/tests/nebula.nix                       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index b4ae91e19d07..db6c42868d5c 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -209,4 +209,4 @@ in
         ${nameToId netName} = {};
       }) cfg.networks);
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/tests/nebula.nix b/nixos/tests/nebula.nix
index c7d71c00f811..b341017295ee 100644
--- a/nixos/tests/nebula.nix
+++ b/nixos/tests/nebula.nix
@@ -193,4 +193,4 @@ in
     node2.succeed("ping -c3 10.0.100.4")
     node4.succeed("ping -c3 10.0.100.2")
   '';
-})
\ No newline at end of file
+})
