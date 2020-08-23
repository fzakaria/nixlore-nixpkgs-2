From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia_x11_beta: 440.66.14 -> 450.51
Date: Sun, 23 Aug 2020 06:15:40 +0000
Message-ID: <96057.patch.071039099afb@nixpkgs.nixlore.dev>
In-Reply-To: <96057@nixpkgs.nixlore.dev>
References: <96057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96057/commits/071039099afb4217382e130f81643a14e125769e
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index ab6a2c6889f2..121e19e0b4f7 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -31,11 +31,10 @@ rec {
 
   beta = if stdenv.hostPlatform.system == "x86_64-linux"
     then generic {
-      version = "440.66.14";
-      sha256_64bit = "0zqn552fya4wakjj6ql6xgkk39apn5sa01sdh58dyz05x7fpzdmv";
-      settingsSha256 = "15psxvd65wi6hmxmd2vvsp2v0m07axw613hb355nh15r1dpkr3ma";
-      persistencedSha256 = "13izz9p2kg9g38gf57g3s2sw7wshp1i9m5pzljh9v82c4c22x1fw";
-      url = https://developer.nvidia.com/vulkan-beta-4406614-linux;
+      version = "450.51";
+      sha256_64bit = "17pam9737jx9vvczma5rafa0rihprccmfz84clb1y4nhbay5alf2";
+      settingsSha256 = "09hc1mjh7s94hy37rslxrxr30kx9a4yfnkmv35wn86b2p9zk3w6n";
+      persistencedSha256 = "0jmri8kj6gffqn8pm8nijhq2airvgid11vj2ffc037l7z4w0s6ar";
     }
     else stable;
 
