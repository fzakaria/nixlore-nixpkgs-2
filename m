From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.os-prober: fix
Date: Sun, 11 Jun 2023 20:05:42 +0000
Message-ID: <237235.r1473813443@nixpkgs.nixlore.dev>
In-Reply-To: <237235@nixpkgs.nixlore.dev>
References: <237235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237235#pullrequestreview-1473813443
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I needed 
```diff
diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 0f7b723d5b3..f473905cdf3 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -84,6 +84,8 @@ in {
           docbook_xsl_ns
           grub2
           kmod.dev
+          kbd.dev
+          kbd.out
           libarchive
           libarchive.dev
           libxml2.bin
```
for the test to pass
