From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/azure-agent: fix missing python
Date: Thu, 24 Nov 2022 17:21:34 +0000
Message-ID: <202707.patch.1678325cea17@nixpkgs.nixlore.dev>
In-Reply-To: <202707@nixpkgs.nixlore.dev>
References: <202707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202707/commits/1678325cea1797ac270cdea52484ffb83d9070eb
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index abe6455a1a69..c48a0d3ce5a4 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -24,6 +24,7 @@ let
                     shadow # for useradd, usermod
                     util-linux # for (u)mount, fdisk, sfdisk, mkswap
                     parted
+                    python
                   ];
     pythonPath = [ pythonPackages.pyasn1 ];
 
