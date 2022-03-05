From: "Jens Schneider" <jens.schneider.ac@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dcpj315w{lpr, -cupswrapper}: whitespace cleanup
Date: Sat, 05 Mar 2022 10:22:05 +0000
Message-ID: <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
In-Reply-To: <162871@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871/commits/bf93d98e9e94b1f8153465e863d589e1b5e37842
X-GitHub-Login: JensAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/brother/dcpj315w/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
index 08f81a1dfc2d..1d78c333720c 100644
--- a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
+++ b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
@@ -35,7 +35,7 @@ rec {
     installPhase = ''
       substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter${model} \
       --replace /opt "$out/opt"
- 
+
       substituteInPlace $out/opt/brother/Printers/${model}/inf/brdcpj315wrc \
       --replace "Letter" "A4"
 
