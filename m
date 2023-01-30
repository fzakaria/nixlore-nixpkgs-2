From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/61] w2ldecode fix
Date: Mon, 30 Jan 2023 10:01:52 +0000
Message-ID: <213532.patch.b63e7e263494@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/b63e7e263494e2bc321d7e063b6128eb430b64a2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/w2ldecode.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/accessibility/talon/w2ldecode.nix b/pkgs/applications/accessibility/talon/w2ldecode.nix
index fbf646a9a01b..5e76bcb18d8e 100644
--- a/pkgs/applications/accessibility/talon/w2ldecode.nix
+++ b/pkgs/applications/accessibility/talon/w2ldecode.nix
@@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
   pname = "w2ldecode";
   version = "unstable-2022-11-29";
 
+  # kenlm = https://github.com/kpu/kenlm
   src = fetchFromGitHub {
     owner = "talonvoice";
     repo = "w2ldecode";
