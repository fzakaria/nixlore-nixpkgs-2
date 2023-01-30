From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/61] wav2letter_0_2 comment
Date: Mon, 30 Jan 2023 10:02:07 +0000
Message-ID: <213532.patch.64e228cdd114@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/64e228cdd1141069bffa8623ba35de5546b8dc79
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/wav2letter_0_2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
index 7021e7de1d02..6f3284f25613 100644
--- a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
+++ b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     glog
     # Use Flashlight's 0.3 branch
     # https://github.com/flashlight/wav2letter/blob/93bffaef9caa9c8711ff383c1fce338e5cb5a506/CMakeLists.txt#L12
+    # flashlight must be build in distributed mode for wav2letter++
     flashlight_0_3
   ];
 
