From: "magnouvean" <85435692+magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update pkgs/applications/networking/instant-messengers/ferdium/default.nix
Date: Thu, 19 May 2022 07:58:02 +0000
Message-ID: <173582.patch.653be2ee7f53@nixpkgs.nixlore.dev>
In-Reply-To: <173582@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582/commits/653be2ee7f53d9ff891556d152a9bf8065d50208
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ferdium: changed formatting

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../networking/instant-messengers/ferdium/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 2787091fe842..41bfaf920f83 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -22,7 +22,9 @@ mkFranzDerivation' rec {
     url = "https://github.com/ferdium/ferdium-app/releases/download/v6.0.0-nightly.40/ferdium_6.0.0-nightly.40_amd64.deb";
     sha256 = "sha256-pDVWVUQRJqFyaMGIhMekNzz8DVq+B8M3fD0JC8+7x2E=";
   };
+
   extraBuildInputs = [ xorg.libxshmfence ];
+
   meta = with lib; {
     description = "All your services in one place built by the community";
     homepage = "https://ferdium.org/";
