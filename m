From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_009/100]_evolution-ews:_3.38.3_=E2=86=92_3.40.0?=
Date: Tue, 06 Apr 2021 20:24:54 +0000
Message-ID: <118688.patch.f7ae91962b13@nixpkgs.nixlore.dev>
In-Reply-To: <118688@nixpkgs.nixlore.dev>
References: <118688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118688/commits/f7ae91962b13efcf9dfb3850f74f666a46b18ef9
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/evolution/evolution-ews/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
index 3471795b435b..e354a9d230fc 100644
--- a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
+++ b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "evolution-ews";
-  version = "3.38.3";
+  version = "3.40.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1s2jpviliazmhnpkh8dc57ga3c3612f2rnc0nfya5ndbi6lpzxhi";
+    sha256 = "0lsz9abxafm6rp1dcdsd6g28z0dljn5l2hy6pc2m22y9dwn7hy70";
   };
 
   nativeBuildInputs = [ cmake gettext intltool pkg-config ];
