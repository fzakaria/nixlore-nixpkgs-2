From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscrypt-proxy2: properly set SystemCallFilter
Date: Sun, 23 Oct 2022 14:28:33 +0000
Message-ID: <197379.patch.2738a024c7af@nixpkgs.nixlore.dev>
In-Reply-To: <197379@nixpkgs.nixlore.dev>
References: <197379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197379/commits/2738a024c7afd197e8e464224fe4a4e46c9ad67f
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnscrypt-proxy2.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
index 99ff5ee0bd8f..de1ca0d2f206 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy2.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy2.nix
@@ -111,7 +111,6 @@ in
           "~@aio"
           "~@keyring"
           "~@memlock"
-          "~@resources"
           "~@setuid"
           "~@timer"
         ];
