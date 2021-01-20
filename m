From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] containerpilot: add spaces as usual
Date: Wed, 20 Jan 2021 14:52:54 +0000
Message-ID: <110177.patch.c1e08257d8f9@nixpkgs.nixlore.dev>
In-Reply-To: <110177@nixpkgs.nixlore.dev>
References: <110177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110177/commits/c1e08257d8f9f6ed48a8b34501898221963ff1c3
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/containerpilot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/cluster/containerpilot/default.nix b/pkgs/applications/networking/cluster/containerpilot/default.nix
index 1955f8e93d66..a294a29ed8d7 100644
--- a/pkgs/applications/networking/cluster/containerpilot/default.nix
+++ b/pkgs/applications/networking/cluster/containerpilot/default.nix
@@ -1,13 +1,16 @@
 { buildGoPackage, fetchFromGitHub }:
+
 buildGoPackage rec {
   version = "3.9.0pre";
   pname = "containerpilot";
+
   src = fetchFromGitHub {
     owner = "joyent";
     repo = pname;
     rev = "d999b632b0c96d9e27f092dc9f81a9d82dfe0106";
     sha256 = "0wsc8canr1c9wzr1lv40yixj9l10c66i6d14yrljsyagl2z02v4n";
   };
+
   goPackagePath = "github.com/joyent/${pname}";
   goDeps = ./deps.nix;
 
