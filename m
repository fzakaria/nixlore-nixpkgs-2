From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-openasar: init at e087078
Date: Fri, 02 Sep 2022 16:05:28 +0000
Message-ID: <189484.patch.40e8a26845d7@nixpkgs.nixlore.dev>
In-Reply-To: <189484@nixpkgs.nixlore.dev>
References: <189484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189484/commits/40e8a26845d776dcc951471b6a1c5e5c2efbd983
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4089fccae28..3bca6741e82b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36407,6 +36407,12 @@ with pkgs;
     branch = "canary";
   };
 
+  discord-openasar = discord.override { withOpenASAR = true; };
+
+  discord-ptb-openasar = discord-ptb.override { withOpenASAR = true; };
+
+  discord-canary-openasar = discord-canary.override { withOpenASAR = true; };
+
   golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
 
   linkchecker = callPackage ../tools/networking/linkchecker { };
