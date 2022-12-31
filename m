From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/i2pd: add more addressbook subscriptions
Date: Sat, 31 Dec 2022 04:17:21 +0000
Message-ID: <208451.patch.eac59febbe21@nixpkgs.nixlore.dev>
In-Reply-To: <208451@nixpkgs.nixlore.dev>
References: <208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208451/commits/eac59febbe2153b25607536f59fc237d1127bbd0
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New subscriptions added by upstream in 2021-01-27 commit
7c8280934a7a25db6ac802cffdeab4f2f8470b77
inr.i2p is retained since it is still active
rus.i2p is excluded, last seen 2022-03-15
---
 nixos/modules/services/networking/i2pd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index c4660de4aca5..eb38635baac2 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -464,6 +464,8 @@ in
           "http://inr.i2p/export/alive-hosts.txt"
           "http://i2p-projekt.i2p/hosts.txt"
           "http://stats.i2p/cgi-bin/newhosts.txt"
+          "http://reg.i2p/hosts.txt"
+          "http://identiguy.i2p/hosts.txt"
         ];
         description = lib.mdDoc ''
           AddressBook subscription URLs
