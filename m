From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/testing-python.nix: Set meta.mainProgram
Date: Thu, 05 May 2022 10:56:05 +0000
Message-ID: <171647.patch.28f99aad3180@nixpkgs.nixlore.dev>
In-Reply-To: <171647@nixpkgs.nixlore.dev>
References: <171647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171647/commits/28f99aad3180b8da8db1bd2f8bbe98947de867c3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index cd2bb2f9d4d4..4ab3cf53045a 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -119,6 +119,7 @@ rec {
         passthru = passthru // {
           inherit nodes;
         };
+        meta.mainProgram = "nixos-test-driver";
       }
       ''
         mkdir -p $out/bin
