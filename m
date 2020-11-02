From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-moduls: clarify future of vend tool
Date: Mon, 02 Nov 2020 05:22:35 +0000
Message-ID: <102426.patch.a90d267da81b@nixpkgs.nixlore.dev>
In-Reply-To: <102426@nixpkgs.nixlore.dev>
References: <102426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102426/commits/a90d267da81b9391cf3b36e1f4286461306846fc
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 1549c83234a8..c875ec24efbc 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -22,6 +22,7 @@
 , deleteVendor ? false
 # Whether to run the vend tool to regenerate the vendor directory.
 # This is useful if any dependency contain C files.
+# TODO: adapt to https://github.com/go-modules-by-example/index/blob/master/012_modvendor/README.md
 , runVend ? false
 
 # We want parallel builds by default
