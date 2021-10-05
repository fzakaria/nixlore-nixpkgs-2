From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/79] nixos/useHostResolvConf: deprecate option
Date: Tue, 05 Oct 2021 19:47:04 +0000
Message-ID: <140669.patch.7006d0d32ddd@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/7006d0d32dddb616351d0cd108958c263bebfb3a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 854badb23f69..2d68dc298dba 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -540,7 +540,7 @@ in
       type = types.bool;
       default = false;
       description = ''
-        In containers, whether to use the
+        <emphasis>Deprecated:</emphasis> in containers, whether to use the
         <filename>resolv.conf</filename> supplied by the host.
       '';
     };
