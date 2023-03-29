From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.0
Date: Wed, 29 Mar 2023 13:27:55 +0000
Message-ID: <223751.patch.98dd9c8bf9e2@nixpkgs.nixlore.dev>
In-Reply-To: <223751@nixpkgs.nixlore.dev>
References: <223751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223751/commits/98dd9c8bf9e25fdb5a2fa61f25f567cd4a29da03
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/alt-ergo/default.nix           |  3 +++
 pkgs/development/compilers/stanc/default.nix     |  2 ++
 pkgs/development/ocaml-modules/alcotest/lwt.nix  |  2 ++
 pkgs/development/ocaml-modules/alsa/default.nix  |  2 ++
 .../ocaml-modules/angstrom-async/default.nix     |  4 +++-
 .../ocaml-modules/angstrom-lwt-unix/default.nix  |  4 +++-
 .../ocaml-modules/angstrom-unix/default.nix      |  4 +++-
 .../ocaml-modules/angstrom/default.nix           |  3 ++-
 pkgs/development/ocaml-modules/ao/default.nix    |  2 ++
 .../ocaml-modules/bisect_ppx/default.nix         |  2 ++
 .../ocaml-modules/bitstring/default.nix          |  4 ++--
 pkgs/development/ocaml-modules/bitstring/ppx.nix |  4 +++-
 pkgs/development/ocaml-modules/bjack/default.nix |  2 ++
 .../ocaml-modules/brisk-reconciler/default.nix   |  2 ++
 .../development/ocaml-modules/cairo2/default.nix |  2 +-
 .../ocaml-modules/camlimages/default.nix         |  8 ++++----
 pkgs/development/ocaml-modules/caqti/async.nix   |  2 ++
 pkgs/development/ocaml-modules/caqti/default.nix |  2 ++
 .../ocaml-modules/caqti/driver-mariadb.nix       |  2 ++
 .../ocaml-modules/caqti/driver-postgresql.nix    |  2 ++
 pkgs/development/ocaml-modules/caqti/dynload.nix |  6 ++++--
 pkgs/development/ocaml-modules/caqti/lwt.nix     |  2 ++
 .../ocaml-modules/caqti/type-calendar.nix        |  2 ++
 .../ocaml-modules/ctypes_stubs_js/default.nix    |  2 ++
 pkgs/development/ocaml-modules/dssi/default.nix  |  4 ++--
 pkgs/development/ocaml-modules/duff/default.nix  |  2 ++
 .../ocaml-modules/dune-configurator/default.nix  | 16 +++++++++++-----
 pkgs/development/ocaml-modules/duppy/default.nix |  2 ++
 pkgs/development/ocaml-modules/elpi/default.nix  |  2 ++
 .../development/ocaml-modules/encore/default.nix |  2 +-
 pkgs/development/ocaml-modules/faad/default.nix  |  2 ++
 pkgs/development/ocaml-modules/faraday/async.nix |  2 ++
 .../ocaml-modules/faraday/default.nix            |  2 ++
 .../ocaml-modules/faraday/lwt-unix.nix           |  2 ++
 pkgs/development/ocaml-modules/faraday/lwt.nix   |  2 ++
 .../development/ocaml-modules/fdkaac/default.nix |  2 ++
 pkgs/development/ocaml-modules/flac/default.nix  |  2 ++
 .../development/ocaml-modules/frei0r/default.nix |  2 ++
 .../ocaml-modules/genspio/default.nix            |  2 ++
 .../ocaml-modules/graphics/default.nix           |  4 ++--
 pkgs/development/ocaml-modules/gsl/default.nix   |  4 ++--
 .../ocaml-modules/gstreamer/default.nix          |  2 ++
 .../ocaml-modules/hack_parallel/default.nix      |  3 ++-
 pkgs/development/ocaml-modules/hpack/default.nix |  2 ++
 .../development/ocaml-modules/httpaf/default.nix |  4 ++--
 pkgs/development/ocaml-modules/hxd/default.nix   |  2 ++
 .../ocaml-modules/inotify/default.nix            |  2 ++
 .../ocaml-modules/integers_stubs_js/default.nix  |  2 ++
 .../ocaml-modules/irmin-watcher/default.nix      |  4 ++--
 pkgs/development/ocaml-modules/iter/default.nix  |  2 ++
 .../janestreet/janePackage_0_14.nix              |  3 ++-
 .../janestreet/janePackage_0_15.nix              |  3 ++-
 .../development/ocaml-modules/jingoo/default.nix |  5 ++---
 .../ocaml-modules/json-data-encoding/bson.nix    |  2 ++
 .../ocaml-modules/json-data-encoding/default.nix |  2 ++
 pkgs/development/ocaml-modules/kafka/default.nix |  4 ++--
 pkgs/development/ocaml-modules/kafka/lwt.nix     |  4 +++-
 .../ocaml-modules/lablgtk3/default.nix           |  2 ++
 .../ocaml-modules/lablgtk3/gtkspell3.nix         |  1 +
 .../ocaml-modules/lablgtk3/sourceview3.nix       |  1 +
 .../development/ocaml-modules/lacaml/default.nix |  4 ++--
 .../development/ocaml-modules/ladspa/default.nix |  4 ++--
 pkgs/development/ocaml-modules/lame/default.nix  |  2 ++
 .../development/ocaml-modules/lastfm/default.nix |  4 ++--
 pkgs/development/ocaml-modules/lens/default.nix  |  4 ++--
 pkgs/development/ocaml-modules/lilv/default.nix  |  2 ++
 pkgs/development/ocaml-modules/lo/default.nix    |  2 ++
 .../ocaml-modules/lwt-canceler/default.nix       |  3 ++-
 .../ocaml-modules/lwt-dllist/default.nix         |  4 ++--
 .../ocaml-modules/lwt-exit/default.nix           |  4 ++--
 .../ocaml-modules/lwt-watcher/default.nix        |  2 +-
 pkgs/development/ocaml-modules/lwt/default.nix   |  2 ++
 .../ocaml-modules/lwt_log/default.nix            |  2 ++
 .../ocaml-modules/lwt_react/default.nix          |  4 ++--
 .../ocaml-modules/lwt_ssl/default.nix            |  2 ++
 pkgs/development/ocaml-modules/mad/default.nix   |  2 ++
 .../mirage-bootvar-unix/default.nix              |  4 ++--
 .../ocaml-modules/mirage-clock/unix.nix          |  4 +++-
 .../ocaml-modules/mirage-device/default.nix      |  4 ++--
 pkgs/development/ocaml-modules/mparser/pcre.nix  |  3 ++-
 pkgs/development/ocaml-modules/notty/default.nix |  2 ++
 .../ocaml-modules/ocaml-gettext/stub.nix         |  4 +++-
 .../ocaml-modules/ocaml-monadic/default.nix      |  4 ++--
 .../ocaml-modules/ocamlfuse/default.nix          |  2 ++
 pkgs/development/ocaml-modules/ocf/default.nix   |  3 ++-
 pkgs/development/ocaml-modules/ocf/ppx.nix       |  4 +++-
 .../ocaml-modules/ocsigen-ppx-rpc/default.nix    |  2 ++
 pkgs/development/ocaml-modules/ogg/default.nix   |  2 ++
 .../development/ocaml-modules/parmap/default.nix |  2 ++
 pkgs/development/ocaml-modules/pcre/default.nix  |  4 ++--
 .../ocaml-modules/portaudio/default.nix          |  2 ++
 .../ocaml-modules/postgresql/default.nix         |  4 ++--
 pkgs/development/ocaml-modules/pp/default.nix    |  2 +-
 .../ocaml-modules/ppx_bap/default.nix            |  5 ++++-
 .../ocaml-modules/ppx_blob/default.nix           |  4 ++--
 .../ocaml-modules/ppx_deriving/default.nix       |  6 +++---
 .../ppx_deriving_cmdliner/default.nix            |  2 ++
 .../ppx_deriving_protobuf/default.nix            |  4 ++--
 .../ppx_deriving_yojson/default.nix              |  2 ++
 .../ocaml-modules/ppx_gen_rec/default.nix        |  2 +-
 .../ocaml-modules/ppx_import/default.nix         |  2 ++
 .../development/ocaml-modules/ppxlib/default.nix |  2 +-
 .../ocaml-modules/pulseaudio/default.nix         |  2 ++
 .../ocaml-modules/resource-pooling/default.nix   |  2 ++
 pkgs/development/ocaml-modules/ringo/default.nix |  2 ++
 pkgs/development/ocaml-modules/ringo/lwt.nix     |  2 ++
 .../ocaml-modules/samplerate/default.nix         |  4 ++--
 .../ocaml-modules/secp256k1/default.nix          |  2 ++
 pkgs/development/ocaml-modules/shine/default.nix |  2 +-
 .../ocaml-modules/soundtouch/default.nix         |  2 ++
 pkgs/development/ocaml-modules/speex/default.nix |  4 ++--
 pkgs/development/ocaml-modules/srt/default.nix   |  2 ++
 pkgs/development/ocaml-modules/ssl/default.nix   |  2 ++
 .../development/ocaml-modules/taglib/default.nix |  2 ++
 .../ocaml-modules/unstrctrd/default.nix          |  2 +-
 pkgs/development/ocaml-modules/uri/default.nix   |  4 ++--
 pkgs/development/ocaml-modules/uri/sexp.nix      |  4 +++-
 .../ocaml-modules/visitors/default.nix           |  4 ++--
 pkgs/development/ocaml-modules/vlq/default.nix   |  2 +-
 .../ocaml-modules/xmlplaylist/default.nix        |  4 ++--
 .../tools/ocaml/ocaml-top/default.nix            |  2 ++
 .../tools/ocaml/ocamlformat/generic.nix          |  4 +---
 pkgs/tools/typesetting/tex/advi/default.nix      | 10 ++++++++--
 123 files changed, 266 insertions(+), 100 deletions(-)

diff --git a/pkgs/applications/science/logic/alt-ergo/default.nix b/pkgs/applications/science/logic/alt-ergo/default.nix
index 75288b5ff80b..c309dd6ecadd 100644
--- a/pkgs/applications/science/logic/alt-ergo/default.nix
+++ b/pkgs/applications/science/logic/alt-ergo/default.nix
@@ -17,6 +17,7 @@ in
 let alt-ergo-lib = ocamlPackages.buildDunePackage rec {
   pname = "alt-ergo-lib";
   inherit version src configureScript;
+  duneVersion = "3";
   configureFlags = [ pname ];
   nativeBuildInputs = [ which ];
   buildInputs = with ocamlPackages; [ dune-configurator ];
@@ -29,6 +30,7 @@ let alt-ergo-lib = ocamlPackages.buildDunePackage rec {
 let alt-ergo-parsers = ocamlPackages.buildDunePackage rec {
   pname = "alt-ergo-parsers";
   inherit version src configureScript;
+  duneVersion = "3";
   configureFlags = [ pname ];
   nativeBuildInputs = [ which ocamlPackages.menhir ];
   propagatedBuildInputs = [ alt-ergo-lib ] ++ (with ocamlPackages; [ camlzip psmt2-frontend ]);
@@ -38,6 +40,7 @@ ocamlPackages.buildDunePackage {
 
   inherit pname version src configureScript;
 
+  duneVersion = "3";
   configureFlags = [ pname ];
 
   nativeBuildInputs = [ which ocamlPackages.menhir ];
diff --git a/pkgs/development/compilers/stanc/default.nix b/pkgs/development/compilers/stanc/default.nix
index b4d0c5e68230..de43662fe00c 100644
--- a/pkgs/development/compilers/stanc/default.nix
+++ b/pkgs/development/compilers/stanc/default.nix
@@ -22,6 +22,8 @@ ocamlPackages.buildDunePackage rec {
       --replace "if Sys.file_exists (to_windows path) then to_windows cmd else cmd" "cmd"
   '';
 
+  duneVersion = "3";
+
   nativeBuildInputs = with ocamlPackages; [
     menhir
   ];
diff --git a/pkgs/development/ocaml-modules/alcotest/lwt.nix b/pkgs/development/ocaml-modules/alcotest/lwt.nix
index c52079f5ccb6..cffac7b674d7 100644
--- a/pkgs/development/ocaml-modules/alcotest/lwt.nix
+++ b/pkgs/development/ocaml-modules/alcotest/lwt.nix
@@ -7,6 +7,8 @@ buildDunePackage {
 
   inherit (alcotest) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ alcotest logs lwt fmt ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/alsa/default.nix b/pkgs/development/ocaml-modules/alsa/default.nix
index 988ca8280dcc..749f718b22a5 100644
--- a/pkgs/development/ocaml-modules/alsa/default.nix
+++ b/pkgs/development/ocaml-modules/alsa/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     sha256 = "1qy22g73qc311rmv41w005rdlj5mfnn4yj1dx1jhqzr31zixl8hj";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ alsa-lib ];
 
diff --git a/pkgs/development/ocaml-modules/angstrom-async/default.nix b/pkgs/development/ocaml-modules/angstrom-async/default.nix
index 8c9f97f81abc..6aad498c682d 100644
--- a/pkgs/development/ocaml-modules/angstrom-async/default.nix
+++ b/pkgs/development/ocaml-modules/angstrom-async/default.nix
@@ -3,10 +3,12 @@
 buildDunePackage rec {
   pname = "angstrom-async";
 
-  inherit (angstrom) version useDune2 src;
+  inherit (angstrom) version src;
 
   minimumOCamlVersion = "4.04.1";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ angstrom async ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/angstrom-lwt-unix/default.nix b/pkgs/development/ocaml-modules/angstrom-lwt-unix/default.nix
index 1bb8833cf079..a4abd8499c13 100644
--- a/pkgs/development/ocaml-modules/angstrom-lwt-unix/default.nix
+++ b/pkgs/development/ocaml-modules/angstrom-lwt-unix/default.nix
@@ -3,10 +3,12 @@
 buildDunePackage rec {
   pname = "angstrom-lwt-unix";
 
-  inherit (angstrom) version useDune2 src;
+  inherit (angstrom) version src;
 
   minimumOCamlVersion = "4.03";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ angstrom ocaml_lwt ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/angstrom-unix/default.nix b/pkgs/development/ocaml-modules/angstrom-unix/default.nix
index af72c7f8d2d9..fe5483b0295c 100644
--- a/pkgs/development/ocaml-modules/angstrom-unix/default.nix
+++ b/pkgs/development/ocaml-modules/angstrom-unix/default.nix
@@ -3,10 +3,12 @@
 buildDunePackage rec {
   pname = "angstrom-unix";
 
-  inherit (angstrom) version useDune2 src;
+  inherit (angstrom) version src;
 
   minimumOCamlVersion = "4.03";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ angstrom ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
index 502bd2ad44d7..4abe8959ec8e 100644
--- a/pkgs/development/ocaml-modules/angstrom/default.nix
+++ b/pkgs/development/ocaml-modules/angstrom/default.nix
@@ -3,7 +3,6 @@
 buildDunePackage rec {
   pname = "angstrom";
   version = "0.15.0";
-  useDune2 = true;
 
   minimumOCamlVersion = "4.04";
 
@@ -14,6 +13,8 @@ buildDunePackage rec {
     sha256 = "1hmrkdcdlkwy7rxhngf3cv3sa61cznnd9p5lmqhx20664gx2ibrh";
   };
 
+  duneVersion = "3";
+
   checkInputs = [ alcotest ppx_let ];
   buildInputs = [ ocaml-syntax-shims ];
   propagatedBuildInputs = [ bigstringaf result ];
diff --git a/pkgs/development/ocaml-modules/ao/default.nix b/pkgs/development/ocaml-modules/ao/default.nix
index 6abc7f98f639..b4314b7039aa 100644
--- a/pkgs/development/ocaml-modules/ao/default.nix
+++ b/pkgs/development/ocaml-modules/ao/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-HhJdb4i9B4gz3emgDCDT4riQuAsY4uP/47biu7EZ+sk=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libao ];
 
diff --git a/pkgs/development/ocaml-modules/bisect_ppx/default.nix b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
index 4ecfea79e155..d72876dbbac3 100644
--- a/pkgs/development/ocaml-modules/bisect_ppx/default.nix
+++ b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
@@ -28,6 +28,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.08";
 
+  duneVersion = "3";
+
   buildInputs = [
     cmdliner
     ppxlib
diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index 12ed4ae787da..0ab8dbf79ed4 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "bitstring";
   version = "4.1.0";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "xguerin";
     repo = pname;
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "0mghsl8b2zd2676mh1r9142hymhvzy9cw8kgkjmirxkn56wbf56b";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ stdlib-shims ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/bitstring/ppx.nix b/pkgs/development/ocaml-modules/bitstring/ppx.nix
index 9eb4c74f574c..87370ef64b20 100644
--- a/pkgs/development/ocaml-modules/bitstring/ppx.nix
+++ b/pkgs/development/ocaml-modules/bitstring/ppx.nix
@@ -9,7 +9,9 @@ else
 
 buildDunePackage rec {
   pname = "ppx_bitstring";
-  inherit (bitstring) version useDune2 src;
+  inherit (bitstring) version src;
+
+  duneVersion = "3";
 
   buildInputs = [ bitstring ppxlib ];
 
diff --git a/pkgs/development/ocaml-modules/bjack/default.nix b/pkgs/development/ocaml-modules/bjack/default.nix
index 197d31638d61..50df6b4d43ed 100644
--- a/pkgs/development/ocaml-modules/bjack/default.nix
+++ b/pkgs/development/ocaml-modules/bjack/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     hash = "sha256-jIxxqBVWphWYyLh+24rTxk4WWfPPdGCvNdevFJEKw70=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ] ++ lib.optionals stdenv.isDarwin [ Accelerate CoreAudio ];
   propagatedBuildInputs = [ libsamplerate libjack2 ];
 
diff --git a/pkgs/development/ocaml-modules/brisk-reconciler/default.nix b/pkgs/development/ocaml-modules/brisk-reconciler/default.nix
index 925f899995f0..22818e29c6e1 100644
--- a/pkgs/development/ocaml-modules/brisk-reconciler/default.nix
+++ b/pkgs/development/ocaml-modules/brisk-reconciler/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-AAB4ZzBnwfwFXOAqX/sIT6imOl70F0YNMt96SWOOE9w=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ reason ];
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/cairo2/default.nix b/pkgs/development/ocaml-modules/cairo2/default.nix
index 0b560f2004f6..8532a5297aa0 100644
--- a/pkgs/development/ocaml-modules/cairo2/default.nix
+++ b/pkgs/development/ocaml-modules/cairo2/default.nix
@@ -11,7 +11,7 @@ buildDunePackage rec {
   };
 
   minimalOCamlVersion = "4.02";
-  useDune2 = true;
+  duneVersion = "3";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ cairo dune-configurator ] ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];
diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
index b6768cfe8c1a..4c5eaf095cde 100644
--- a/pkgs/development/ocaml-modules/camlimages/default.nix
+++ b/pkgs/development/ocaml-modules/camlimages/default.nix
@@ -1,13 +1,11 @@
 { lib, fetchFromGitLab, buildDunePackage, dune-configurator, cppo
-, graphics, lablgtk, stdio
+, graphics, lablgtk, stdio, findlib
 }:
 
 buildDunePackage rec {
   pname = "camlimages";
   version = "5.0.4";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.07";
 
   src = fetchFromGitLab {
@@ -17,8 +15,10 @@ buildDunePackage rec {
     sha256 = "1m2c76ghisg73dikz2ifdkrbkgiwa0hcmp21f2fm2rkbf02rq3f4";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ cppo ];
-  buildInputs = [ dune-configurator graphics lablgtk stdio ];
+  buildInputs = [ dune-configurator graphics lablgtk stdio findlib ];
 
   meta = with lib; {
     branch = "5.0";
diff --git a/pkgs/development/ocaml-modules/caqti/async.nix b/pkgs/development/ocaml-modules/caqti/async.nix
index 148694770777..328cf37986d2 100644
--- a/pkgs/development/ocaml-modules/caqti/async.nix
+++ b/pkgs/development/ocaml-modules/caqti/async.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "caqti-async";
   inherit (caqti) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ async_kernel async_unix caqti core_kernel ];
 
   meta = caqti.meta // { description = "Async support for Caqti"; };
diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 18b55b9857ef..e65c312cac28 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -14,6 +14,8 @@ buildDunePackage rec {
     sha256 = "sha256-PQBgJBNx3IcE6/vyNIf26a2xStU22LBhff8eM6UPaJ4=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ cppo ];
   propagatedBuildInputs = [ logs ptime uri bigstringaf ];
   checkInputs = [ re cmdliner alcotest ];
diff --git a/pkgs/development/ocaml-modules/caqti/driver-mariadb.nix b/pkgs/development/ocaml-modules/caqti/driver-mariadb.nix
index bff515eff381..b70ada03a835 100644
--- a/pkgs/development/ocaml-modules/caqti/driver-mariadb.nix
+++ b/pkgs/development/ocaml-modules/caqti/driver-mariadb.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "caqti-driver-mariadb";
   inherit (caqti) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ caqti mariadb ];
 
   meta = caqti.meta // {
diff --git a/pkgs/development/ocaml-modules/caqti/driver-postgresql.nix b/pkgs/development/ocaml-modules/caqti/driver-postgresql.nix
index f33e38fab8df..d48ae1186bf7 100644
--- a/pkgs/development/ocaml-modules/caqti/driver-postgresql.nix
+++ b/pkgs/development/ocaml-modules/caqti/driver-postgresql.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "caqti-driver-postgresql";
   inherit (caqti) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ caqti postgresql ];
 
   meta = caqti.meta // {
diff --git a/pkgs/development/ocaml-modules/caqti/dynload.nix b/pkgs/development/ocaml-modules/caqti/dynload.nix
index 8e6a30a1a312..dfd52e24dd1e 100644
--- a/pkgs/development/ocaml-modules/caqti/dynload.nix
+++ b/pkgs/development/ocaml-modules/caqti/dynload.nix
@@ -1,10 +1,12 @@
-{ lib, buildDunePackage, caqti }:
+{ lib, buildDunePackage, caqti, findlib }:
 
 buildDunePackage {
   pname = "caqti-dynload";
   inherit (caqti) version src;
 
-  propagatedBuildInputs = [ caqti ];
+  duneVersion = "3";
+
+  propagatedBuildInputs = [ caqti findlib ];
 
   meta = caqti.meta // {
     description = "Dynamic linking of Caqti drivers using findlib.dynload";
diff --git a/pkgs/development/ocaml-modules/caqti/lwt.nix b/pkgs/development/ocaml-modules/caqti/lwt.nix
index d06421136280..66e5a7ce293d 100644
--- a/pkgs/development/ocaml-modules/caqti/lwt.nix
+++ b/pkgs/development/ocaml-modules/caqti/lwt.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "caqti-lwt";
   inherit (caqti) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ caqti logs lwt ];
 
   meta = caqti.meta // { description = "Lwt support for Caqti"; };
diff --git a/pkgs/development/ocaml-modules/caqti/type-calendar.nix b/pkgs/development/ocaml-modules/caqti/type-calendar.nix
index 26b0887f20e8..db4d5983aedf 100644
--- a/pkgs/development/ocaml-modules/caqti/type-calendar.nix
+++ b/pkgs/development/ocaml-modules/caqti/type-calendar.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "caqti-type-calendar";
   inherit (caqti) src version;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ calendar caqti ];
 
   meta = caqti.meta // {
diff --git a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
index edb31f1836bf..1ee01b2810a8 100644
--- a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
+++ b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
@@ -18,6 +18,8 @@ buildDunePackage rec {
     sha256 = "sha256-OJIzg2hnwkXkQHd4bRR051eLf4HNWa/XExxbj46SyUs=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ integers_stubs_js ];
   nativeCheckInputs = [
     nodejs
diff --git a/pkgs/development/ocaml-modules/dssi/default.nix b/pkgs/development/ocaml-modules/dssi/default.nix
index b8235cef9690..3c9e04db8a36 100644
--- a/pkgs/development/ocaml-modules/dssi/default.nix
+++ b/pkgs/development/ocaml-modules/dssi/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "dssi";
   version = "0.1.5";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-dssi";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "1frbmx1aznwp60r6bkx1whqyr6mkflvd9ysmjg7s7b80mh0s4ix6";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ladspa alsa-lib ];
 
diff --git a/pkgs/development/ocaml-modules/duff/default.nix b/pkgs/development/ocaml-modules/duff/default.nix
index 583949cf1da4..89fc1817b3eb 100644
--- a/pkgs/development/ocaml-modules/duff/default.nix
+++ b/pkgs/development/ocaml-modules/duff/default.nix
@@ -18,6 +18,8 @@ buildDunePackage rec {
     sha256 = "sha256-0eqpfPWNOHYjkcjXRnZUTUFF0/L9E+TNoOqKCETN5hI=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ fmt ];
 
   doCheck = lib.versionAtLeast ocaml.version "4.08";
diff --git a/pkgs/development/ocaml-modules/dune-configurator/default.nix b/pkgs/development/ocaml-modules/dune-configurator/default.nix
index cdb1e3fc2005..ba3c5d514781 100644
--- a/pkgs/development/ocaml-modules/dune-configurator/default.nix
+++ b/pkgs/development/ocaml-modules/dune-configurator/default.nix
@@ -1,17 +1,23 @@
-{ lib, buildDunePackage, dune_2, csexp, result }:
+{ lib, buildDunePackage, dune_3, csexp }:
 
 buildDunePackage rec {
   pname = "dune-configurator";
 
-  inherit (dune_2) src version patches;
+  inherit (dune_3) src version patches;
 
-  duneVersion = "2";
+  # This fixes finding csexp
+  postPatch = ''
+    rm -rf ./vendor
+    rm -rf vendor/pp vendor/csexp
+  '';
 
-  minimalOCamlVersion = "4.03";
+  duneVersion = "3";
+
+  minimalOCamlVersion = "4.04";
 
   dontAddPrefix = true;
 
-  propagatedBuildInputs = [ csexp result ];
+  propagatedBuildInputs = [ csexp ];
 
   meta = with lib; {
     description = "Helper library for gathering system configuration";
diff --git a/pkgs/development/ocaml-modules/duppy/default.nix b/pkgs/development/ocaml-modules/duppy/default.nix
index 48d360deb23f..d0ef4e826d9a 100644
--- a/pkgs/development/ocaml-modules/duppy/default.nix
+++ b/pkgs/development/ocaml-modules/duppy/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "132dawca1p5s965m40ldmnihlpgfm47y62kfbzgim7sgsdwxxw5y";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ ocaml_pcre ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index e921ffd06456..3c9c4b63b9bb 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -36,6 +36,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.04";
 
+  duneVersion = "3";
+
   # atdgen is both a library and executable
   nativeBuildInputs = [ perl ]
   ++ [ (if lib.versionAtLeast version "1.15" || version == "dev" then menhir else camlp5) ]
diff --git a/pkgs/development/ocaml-modules/encore/default.nix b/pkgs/development/ocaml-modules/encore/default.nix
index 7c15edabd589..13e73d7e691b 100644
--- a/pkgs/development/ocaml-modules/encore/default.nix
+++ b/pkgs/development/ocaml-modules/encore/default.nix
@@ -19,7 +19,7 @@ buildDunePackage rec {
     sha256 = "a406bc9863b04bb424692045939d6c170a2bb65a98521ae5608d25b0559344f6";
   };
 
-  useDune2 = true;
+  duneVersion = "3";
 
   propagatedBuildInputs = [ angstrom fmt bigstringaf ];
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/faad/default.nix b/pkgs/development/ocaml-modules/faad/default.nix
index a2705a27d929..e39732aa193f 100644
--- a/pkgs/development/ocaml-modules/faad/default.nix
+++ b/pkgs/development/ocaml-modules/faad/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-3ayKZhgJAgsoOqn0InSrM5f3TImRHOQMtWETICo4t3o=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ faad2 ];
diff --git a/pkgs/development/ocaml-modules/faraday/async.nix b/pkgs/development/ocaml-modules/faraday/async.nix
index f24866a815c1..230699adf591 100644
--- a/pkgs/development/ocaml-modules/faraday/async.nix
+++ b/pkgs/development/ocaml-modules/faraday/async.nix
@@ -6,6 +6,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.08";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ faraday core_unix async ];
 
   meta = faraday.meta // {
diff --git a/pkgs/development/ocaml-modules/faraday/default.nix b/pkgs/development/ocaml-modules/faraday/default.nix
index 0dcfd5ec02de..08351ccbf77b 100644
--- a/pkgs/development/ocaml-modules/faraday/default.nix
+++ b/pkgs/development/ocaml-modules/faraday/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     sha256 = "sha256-wR4kDocR1t3OLRuudXH8IccYde552O6Gvo5BHNxRbAI=";
   };
 
+  duneVersion = "3";
+
   checkInputs = [ alcotest ];
   propagatedBuildInputs = [ bigstringaf ];
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/faraday/lwt-unix.nix b/pkgs/development/ocaml-modules/faraday/lwt-unix.nix
index a184011e9137..d0fd89e2ff87 100644
--- a/pkgs/development/ocaml-modules/faraday/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/faraday/lwt-unix.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "faraday-lwt-unix";
   inherit (faraday) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ lwt faraday-lwt ];
 
   meta = faraday.meta // {
diff --git a/pkgs/development/ocaml-modules/faraday/lwt.nix b/pkgs/development/ocaml-modules/faraday/lwt.nix
index 2db306254f3f..735235c84043 100644
--- a/pkgs/development/ocaml-modules/faraday/lwt.nix
+++ b/pkgs/development/ocaml-modules/faraday/lwt.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "faraday-lwt";
   inherit (faraday) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ faraday lwt ];
 
   meta = faraday.meta // {
diff --git a/pkgs/development/ocaml-modules/fdkaac/default.nix b/pkgs/development/ocaml-modules/fdkaac/default.nix
index f31a94e2c7d6..9370081f6fe5 100644
--- a/pkgs/development/ocaml-modules/fdkaac/default.nix
+++ b/pkgs/development/ocaml-modules/fdkaac/default.nix
@@ -12,6 +12,8 @@ buildDunePackage rec {
     hash = "sha256-cTPPQKBq0EFo35eK7TXlszbodHYIg1g7v+yQ/rG7Y9I=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ fdk_aac ];
 
diff --git a/pkgs/development/ocaml-modules/flac/default.nix b/pkgs/development/ocaml-modules/flac/default.nix
index d79416b7053a..aa5408c133a1 100644
--- a/pkgs/development/ocaml-modules/flac/default.nix
+++ b/pkgs/development/ocaml-modules/flac/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-oMmxZtphEX/OPfyTumjkWQJidAjSRqriygaTjVJTCG0=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ogg flac.dev ];
diff --git a/pkgs/development/ocaml-modules/frei0r/default.nix b/pkgs/development/ocaml-modules/frei0r/default.nix
index 4f4a64d220a4..b1d2a6420e6f 100644
--- a/pkgs/development/ocaml-modules/frei0r/default.nix
+++ b/pkgs/development/ocaml-modules/frei0r/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-eh/ymZO/3a1z6uvZdnXgma/7AU2NBVs2lddA+R/kuQA=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ frei0r ];
diff --git a/pkgs/development/ocaml-modules/genspio/default.nix b/pkgs/development/ocaml-modules/genspio/default.nix
index 44742cba04ab..54b2292ff688 100644
--- a/pkgs/development/ocaml-modules/genspio/default.nix
+++ b/pkgs/development/ocaml-modules/genspio/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     sha256 = "sha256:1788cnn10idp5i1hggg4pys7k0w8m3h2p4xa42jipfg4cpj7shaf";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ base fmt ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/graphics/default.nix b/pkgs/development/ocaml-modules/graphics/default.nix
index 38db74fc9faf..b09cbe527454 100644
--- a/pkgs/development/ocaml-modules/graphics/default.nix
+++ b/pkgs/development/ocaml-modules/graphics/default.nix
@@ -5,13 +5,13 @@ buildDunePackage rec {
   pname = "graphics";
   version = "5.1.2";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/ocaml/graphics/releases/download/${version}/graphics-${version}.tbz";
     sha256 = "sha256-QA/YHSPxy0FGuWl5NCwkeXHdVPWHn/0vgOx80CEuMtQ=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libX11 ];
 
diff --git a/pkgs/development/ocaml-modules/gsl/default.nix b/pkgs/development/ocaml-modules/gsl/default.nix
index 4588d0c04b04..ef262dc950fc 100644
--- a/pkgs/development/ocaml-modules/gsl/default.nix
+++ b/pkgs/development/ocaml-modules/gsl/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "gsl";
   version = "1.24.3";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.08";
 
   src = fetchurl {
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "1mpzcgbrha2l8iikqbmn32668v2mnnsykxg5n5jgs0qnskn2nvrn";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator gsl ];
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Accelerate ];
diff --git a/pkgs/development/ocaml-modules/gstreamer/default.nix b/pkgs/development/ocaml-modules/gstreamer/default.nix
index 34407299914a..c4a5c7e8f7c1 100644
--- a/pkgs/development/ocaml-modules/gstreamer/default.nix
+++ b/pkgs/development/ocaml-modules/gstreamer/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "0y8xi1q0ld4hrk96bn6jfh9slyjrxmnlhm662ynacp3yzalp8jji";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ] ++ lib.optionals stdenv.isDarwin [ AppKit Foundation ];
   propagatedBuildInputs = [ glib.dev gst_all_1.gstreamer.dev gst_all_1.gst-plugins-base ];
diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
index afd49b871656..f72008f66277 100644
--- a/pkgs/development/ocaml-modules/hack_parallel/default.nix
+++ b/pkgs/development/ocaml-modules/hack_parallel/default.nix
@@ -3,7 +3,6 @@
 buildDunePackage rec {
   pname = "hack_parallel";
   version = "1.0.1";
-  useDune2 = true;
   minimumOcamlVersion = "4.04.1";
 
   src = fetchFromGitHub {
@@ -13,6 +12,8 @@ buildDunePackage rec {
     sha256 = "0qjlkw35r4q2cm0n2x0i73zvx1xgrp6axaia2nm8zxpm49mid629";
   };
 
+  duneVersion = "3";
+
   patches = [ ./hack_parallel.patch ];
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/ocaml-modules/hpack/default.nix b/pkgs/development/ocaml-modules/hpack/default.nix
index 5ebb14f30b88..606b7a6d575d 100644
--- a/pkgs/development/ocaml-modules/hpack/default.nix
+++ b/pkgs/development/ocaml-modules/hpack/default.nix
@@ -16,6 +16,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.04";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     angstrom
     faraday
diff --git a/pkgs/development/ocaml-modules/httpaf/default.nix b/pkgs/development/ocaml-modules/httpaf/default.nix
index 508b2e4b7f76..a65381b0b969 100644
--- a/pkgs/development/ocaml-modules/httpaf/default.nix
+++ b/pkgs/development/ocaml-modules/httpaf/default.nix
@@ -6,8 +6,6 @@ buildDunePackage rec {
   pname = "httpaf";
   version = "0.7.1";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "inhabitedtype";
     repo = pname;
@@ -15,6 +13,8 @@ buildDunePackage rec {
     sha256 = "0zk78af3qyvf6w66mg8sxygr6ndayzqw5s3zfxibvn121xwni26z";
   };
 
+  duneVersion = "3";
+
   checkInputs = [ alcotest ];
   propagatedBuildInputs = [ angstrom faraday ];
   doCheck = lib.versionAtLeast ocaml.version "4.08";
diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
index 54ce87de99ee..dc725c1cfead 100644
--- a/pkgs/development/ocaml-modules/hxd/default.nix
+++ b/pkgs/development/ocaml-modules/hxd/default.nix
@@ -14,6 +14,8 @@ buildDunePackage rec {
     sha256 = "a00290abb8538e79b32ddc22ed9b301b9806bc4c03eb1e5105b14af47dabec9f";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = lib.optional withLwt lwt;
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/inotify/default.nix b/pkgs/development/ocaml-modules/inotify/default.nix
index 2dce9320afd4..1cb7c455405a 100644
--- a/pkgs/development/ocaml-modules/inotify/default.nix
+++ b/pkgs/development/ocaml-modules/inotify/default.nix
@@ -14,6 +14,8 @@ buildDunePackage rec {
     hash = "sha256-2ATFF3HeATjhWgW4dG4jheQ9m1oE8xTQ7mpMT/1Jdp8=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ lwt ];
 
   checkInputs = [ ounit2 fileutils ];
diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
index 59d47d2daf5f..832f061f5a84 100644
--- a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -16,6 +16,8 @@ buildDunePackage rec {
     sha256 = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ zarith_stubs_js ];
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/irmin-watcher/default.nix b/pkgs/development/ocaml-modules/irmin-watcher/default.nix
index 7304528b7dc5..ea91e3f33626 100644
--- a/pkgs/development/ocaml-modules/irmin-watcher/default.nix
+++ b/pkgs/development/ocaml-modules/irmin-watcher/default.nix
@@ -6,13 +6,13 @@ buildDunePackage rec {
   pname = "irmin-watcher";
   version = "0.5.0";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/mirage/irmin-watcher/releases/download/${version}/irmin-watcher-${version}.tbz";
     sha256 = "sha256-vq4kwaz4QUG9x0fGEbQMAuDGjlT3/6lm8xiXTUqJmZM=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ astring fmt logs ocaml_lwt ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/iter/default.nix b/pkgs/development/ocaml-modules/iter/default.nix
index 26adaf06d1ee..3ea2c5f846bb 100644
--- a/pkgs/development/ocaml-modules/iter/default.nix
+++ b/pkgs/development/ocaml-modules/iter/default.nix
@@ -14,6 +14,8 @@ buildDunePackage rec {
     sha256 = "sha256-FbM/Vk/h4wkrBjyf9/QXTvTOA0nNqsdHP1mDnVkg1is=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ result seq ];
 
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
index e3c3efc9999e..8873cb5acdd9 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
@@ -9,7 +9,6 @@
 , ...}@args:
 
 buildDunePackage (args // {
-  useDune2 = true;
   inherit version buildInputs;
 
   inherit minimumOCamlVersion;
@@ -21,6 +20,8 @@ buildDunePackage (args // {
     sha256 = hash;
   };
 
+  duneVersion = "3";
+
   inherit doCheck;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
index 7306ce46bf99..837a389df489 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
@@ -9,7 +9,6 @@
 , ...}@args:
 
 buildDunePackage (args // {
-  useDune2 = true;
   inherit version buildInputs;
 
   inherit minimumOCamlVersion;
@@ -21,6 +20,8 @@ buildDunePackage (args // {
     sha256 = hash;
   };
 
+  duneVersion = "3";
+
   inherit doCheck;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/jingoo/default.nix b/pkgs/development/ocaml-modules/jingoo/default.nix
index 5ee48d3ed2d6..a5bf2220c823 100644
--- a/pkgs/development/ocaml-modules/jingoo/default.nix
+++ b/pkgs/development/ocaml-modules/jingoo/default.nix
@@ -6,8 +6,6 @@ buildDunePackage rec {
   pname = "jingoo";
   version = "1.4.4";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.04";
 
   src = fetchFromGitHub {
@@ -17,12 +15,13 @@ buildDunePackage rec {
     sha256 = "sha256-qIw69OE7wYyZYKnIc9QrmF8MzY5Fg5pBFyIpexmaYxA=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ menhir ];
   propagatedBuildInputs = [ ppxlib ppx_deriving re uutf uucp ];
   checkInputs = [ ounit2 ];
   doCheck = true;
 
-
   meta = with lib; {
     homepage = "https://github.com/tategakibunko/jingoo";
     description = "OCaml template engine almost compatible with jinja2";
diff --git a/pkgs/development/ocaml-modules/json-data-encoding/bson.nix b/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
index 46810ab1566b..c0d1a5260bc7 100644
--- a/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
+++ b/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
@@ -5,6 +5,8 @@ buildDunePackage {
 
   inherit (json-data-encoding) version src doCheck;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     json-data-encoding
     ocplib-endian
diff --git a/pkgs/development/ocaml-modules/json-data-encoding/default.nix b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
index 13b81d9c5271..3f970543900e 100644
--- a/pkgs/development/ocaml-modules/json-data-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-4FNUU82sq3ylgw0lxHlwi1OV58NRRh9zJqE47YyQZSc=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     uri
   ];
diff --git a/pkgs/development/ocaml-modules/kafka/default.nix b/pkgs/development/ocaml-modules/kafka/default.nix
index 7636942033a9..ecf62b8cb845 100644
--- a/pkgs/development/ocaml-modules/kafka/default.nix
+++ b/pkgs/development/ocaml-modules/kafka/default.nix
@@ -5,13 +5,13 @@ buildDunePackage rec {
   pname = "kafka";
   version = "0.5";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/didier-wenzek/ocaml-kafka/releases/download/${version}/kafka-${version}.tbz";
     sha256 = "0m9212yap0a00hd0f61i4y4fna3141p77qj3mm7jl1h4q60jdhvy";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ rdkafka zlib ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/kafka/lwt.nix b/pkgs/development/ocaml-modules/kafka/lwt.nix
index a6cef66b2761..c3c3bea24c6e 100644
--- a/pkgs/development/ocaml-modules/kafka/lwt.nix
+++ b/pkgs/development/ocaml-modules/kafka/lwt.nix
@@ -7,7 +7,9 @@
 buildDunePackage rec {
   pname = "kafka_lwt";
 
-  inherit (kafka) version useDune2 src;
+  inherit (kafka) version src;
+
+  duneVersion = "3";
 
   buildInputs = [ cmdliner ];
 
diff --git a/pkgs/development/ocaml-modules/lablgtk3/default.nix b/pkgs/development/ocaml-modules/lablgtk3/default.nix
index bd820e8042a7..d31c9a624535 100644
--- a/pkgs/development/ocaml-modules/lablgtk3/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk3/default.nix
@@ -16,6 +16,8 @@ buildDunePackage rec {
     sha256 = "sha256-1kXJP+tKudP3qfosTgZAQueNK46H9aLevEj6wxPKDWY=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator camlp-streams ];
   propagatedBuildInputs = [ gtk3 cairo2 ];
diff --git a/pkgs/development/ocaml-modules/lablgtk3/gtkspell3.nix b/pkgs/development/ocaml-modules/lablgtk3/gtkspell3.nix
index be57c7e7146f..41d5e7e5f271 100644
--- a/pkgs/development/ocaml-modules/lablgtk3/gtkspell3.nix
+++ b/pkgs/development/ocaml-modules/lablgtk3/gtkspell3.nix
@@ -2,6 +2,7 @@
 
 buildDunePackage {
   pname = "lablgtk3-gtkspell3";
+  duneVersion = "3";
   buildInputs = [ gtkspell3 ] ++ lablgtk3.buildInputs;
   propagatedBuildInputs = [ lablgtk3 ];
   inherit (lablgtk3) src version meta nativeBuildInputs;
diff --git a/pkgs/development/ocaml-modules/lablgtk3/sourceview3.nix b/pkgs/development/ocaml-modules/lablgtk3/sourceview3.nix
index 0e8ba3ef3ffe..e4a90b61bdc5 100644
--- a/pkgs/development/ocaml-modules/lablgtk3/sourceview3.nix
+++ b/pkgs/development/ocaml-modules/lablgtk3/sourceview3.nix
@@ -2,6 +2,7 @@
 
 buildDunePackage {
   pname = "lablgtk3-sourceview3";
+  duneVersion = "3";
   buildInputs = lablgtk3.buildInputs ++ [ gtksourceview ];
   propagatedBuildInputs = [ lablgtk3 ];
   inherit (lablgtk3) src version meta nativeBuildInputs;
diff --git a/pkgs/development/ocaml-modules/lacaml/default.nix b/pkgs/development/ocaml-modules/lacaml/default.nix
index fc2327b736e9..63b206c6cd3f 100644
--- a/pkgs/development/ocaml-modules/lacaml/default.nix
+++ b/pkgs/development/ocaml-modules/lacaml/default.nix
@@ -8,8 +8,6 @@ buildDunePackage rec {
   pname = "lacaml";
   version = "11.0.8";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.08";
 
   src = fetchurl {
@@ -17,6 +15,8 @@ buildDunePackage rec {
     sha256 = "1i47wqnd9iy6ndbi9zfahpb592gahp6im26rgpwch13vgzk3kifd";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ lapack blas ] ++
     lib.optionals stdenv.isDarwin
diff --git a/pkgs/development/ocaml-modules/ladspa/default.nix b/pkgs/development/ocaml-modules/ladspa/default.nix
index b037a61a0fb4..2317c2045986 100644
--- a/pkgs/development/ocaml-modules/ladspa/default.nix
+++ b/pkgs/development/ocaml-modules/ladspa/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "ladspa";
   version = "0.2.2";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ladspa";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "1y83infjaz9apzyvaaqw331zqdysmn3bpidfab061v3bczv4jzbz";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ladspaH ];
 
diff --git a/pkgs/development/ocaml-modules/lame/default.nix b/pkgs/development/ocaml-modules/lame/default.nix
index 85d02538ab0b..307a77a5ee13 100644
--- a/pkgs/development/ocaml-modules/lame/default.nix
+++ b/pkgs/development/ocaml-modules/lame/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     sha256 = "sha256-oRxP1OM0pGdz8CB+ou7kbbrNaB1x9z9KTfciLsivFnI=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ lame ];
diff --git a/pkgs/development/ocaml-modules/lastfm/default.nix b/pkgs/development/ocaml-modules/lastfm/default.nix
index 41bdac459b31..4337bfd7474f 100644
--- a/pkgs/development/ocaml-modules/lastfm/default.nix
+++ b/pkgs/development/ocaml-modules/lastfm/default.nix
@@ -12,8 +12,6 @@ buildDunePackage rec {
   pname = "lastfm";
   version = "0.3.3";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-lastfm";
@@ -21,6 +19,8 @@ buildDunePackage rec {
     sha256 = "1sz400ny9h7fs20k7600q475q164x49ba30ls3q9y35rhm3g2y2b";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ xmlplaylist ocaml_pcre ocamlnet ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/lens/default.nix b/pkgs/development/ocaml-modules/lens/default.nix
index c9cd5572bc7f..dd4b8f88dfb1 100644
--- a/pkgs/development/ocaml-modules/lens/default.nix
+++ b/pkgs/development/ocaml-modules/lens/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "lens";
   version = "1.2.5";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "pdonadeo";
     repo = "ocaml-lens";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "1k23n7pa945fk6nbaq6nlkag5kg97wsw045ghz4gqp8b9i2im3vn";
   };
 
+  duneVersion = "3";
+
   minimalOCamlVersion = "4.10";
   buildInputs = [ ppx_deriving ppxlib ];
 
diff --git a/pkgs/development/ocaml-modules/lilv/default.nix b/pkgs/development/ocaml-modules/lilv/default.nix
index 501182db7a96..681ef9bc32cb 100644
--- a/pkgs/development/ocaml-modules/lilv/default.nix
+++ b/pkgs/development/ocaml-modules/lilv/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.03.0";
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ctypes lilv ];
 
diff --git a/pkgs/development/ocaml-modules/lo/default.nix b/pkgs/development/ocaml-modules/lo/default.nix
index 57e7dea51604..45345e6e4563 100644
--- a/pkgs/development/ocaml-modules/lo/default.nix
+++ b/pkgs/development/ocaml-modules/lo/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "0mi8h6f6syxjkxz493l5c3l270pvxx33pz0k3v5465wqjsnppar2";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ liblo ];
 
diff --git a/pkgs/development/ocaml-modules/lwt-canceler/default.nix b/pkgs/development/ocaml-modules/lwt-canceler/default.nix
index 97b27157265e..a77930af2711 100644
--- a/pkgs/development/ocaml-modules/lwt-canceler/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-canceler/default.nix
@@ -10,7 +10,8 @@ buildDunePackage rec {
     rev = "v${version}";
     sha256 = "1xbb7012hp901b755kxmfgg293rz34rkhwzg2z9i6sakwd7i0h9p";
   };
-  useDune2 = true;
+
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     lwt
diff --git a/pkgs/development/ocaml-modules/lwt-dllist/default.nix b/pkgs/development/ocaml-modules/lwt-dllist/default.nix
index b28981b1b779..7a3909be2b18 100644
--- a/pkgs/development/ocaml-modules/lwt-dllist/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-dllist/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "lwt-dllist";
   version = "1.0.1";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.02";
 
   src = fetchurl {
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "e86ce75e40f00d51514cf8b2e71e5184c4cb5dae96136be24613406cfc0dba6e";
   };
 
+  duneVersion = "3";
+
   checkInputs = [
     lwt
   ];
diff --git a/pkgs/development/ocaml-modules/lwt-exit/default.nix b/pkgs/development/ocaml-modules/lwt-exit/default.nix
index a2a6f14524f9..f00bb3838971 100644
--- a/pkgs/development/ocaml-modules/lwt-exit/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-exit/default.nix
@@ -15,10 +15,10 @@ buildDunePackage rec {
     sha256 = "1k763bmj1asj9ijar39rh3h1d59rckmsf21h2y8966lgglsf42bd";
   };
 
-  useDune2 = true;
-
   minimalOCamlVersion = "4.08";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     lwt
     ptime
diff --git a/pkgs/development/ocaml-modules/lwt-watcher/default.nix b/pkgs/development/ocaml-modules/lwt-watcher/default.nix
index db94ce3d62d1..9cc660aa98de 100644
--- a/pkgs/development/ocaml-modules/lwt-watcher/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-watcher/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
     sha256 = "sha256-35Z73bSzEEgTabNH2cD9lRdDczsyIMZR2ktyKx4aN9k=";
   };
 
-  useDune2 = true;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     lwt
diff --git a/pkgs/development/ocaml-modules/lwt/default.nix b/pkgs/development/ocaml-modules/lwt/default.nix
index 8004cfcd4bb4..709db5019f8b 100644
--- a/pkgs/development/ocaml-modules/lwt/default.nix
+++ b/pkgs/development/ocaml-modules/lwt/default.nix
@@ -15,6 +15,8 @@ buildDunePackage rec {
     sha256 = "sha256-XstKs0tMwliCyXnP0Vzi5WC27HKJGnATUYtbbQmH1TE=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ cppo ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libev ocplib-endian ];
diff --git a/pkgs/development/ocaml-modules/lwt_log/default.nix b/pkgs/development/ocaml-modules/lwt_log/default.nix
index 5a57c31969e9..8df5830f480d 100644
--- a/pkgs/development/ocaml-modules/lwt_log/default.nix
+++ b/pkgs/development/ocaml-modules/lwt_log/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     sha256 = "sha256-ODTD3KceEnrEzD01CeuNg4BNKOtKZEpYaDIB+RIte1U=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ lwt ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/lwt_react/default.nix b/pkgs/development/ocaml-modules/lwt_react/default.nix
index f6f2bc0f4ef3..aefd598ac278 100644
--- a/pkgs/development/ocaml-modules/lwt_react/default.nix
+++ b/pkgs/development/ocaml-modules/lwt_react/default.nix
@@ -4,8 +4,6 @@ buildDunePackage {
   pname = "lwt_react";
   version = "1.1.5";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "lwt";
@@ -13,6 +11,8 @@ buildDunePackage {
     sha256 = "sha256:1jbjz2rsz3j56k8vh5qlmm87hhkr250bs2m3dvpy9vsri8rkzj9z";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ cppo ];
 
   propagatedBuildInputs = [ lwt react ];
diff --git a/pkgs/development/ocaml-modules/lwt_ssl/default.nix b/pkgs/development/ocaml-modules/lwt_ssl/default.nix
index c33f623529a6..2e3088a50110 100644
--- a/pkgs/development/ocaml-modules/lwt_ssl/default.nix
+++ b/pkgs/development/ocaml-modules/lwt_ssl/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-d/jkTI/D2LVi9nrndRGgqg6ca1FcmRKknR7YXyA7gWw=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ ssl lwt ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/mad/default.nix b/pkgs/development/ocaml-modules/mad/default.nix
index 79e2fd035f5a..100ada5d97eb 100644
--- a/pkgs/development/ocaml-modules/mad/default.nix
+++ b/pkgs/development/ocaml-modules/mad/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-iJjANV2M68v3C3db1n9Y8V6yJKuDBDSjtMteamndN7U=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libmad ];
 
diff --git a/pkgs/development/ocaml-modules/mirage-bootvar-unix/default.nix b/pkgs/development/ocaml-modules/mirage-bootvar-unix/default.nix
index d34513afef9f..df9afb053eac 100644
--- a/pkgs/development/ocaml-modules/mirage-bootvar-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-bootvar-unix/default.nix
@@ -6,13 +6,13 @@ buildDunePackage rec {
   pname = "mirage-bootvar-unix";
   version = "0.1.0";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/mirage/mirage-bootvar-unix/releases/download/${version}/mirage-bootvar-unix-${version}.tbz";
     sha256 = "0r92s6y7nxg0ci330a7p0hii4if51iq0sixn20cnm5j4a2clprbf";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ lwt parse-argv ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/mirage-clock/unix.nix b/pkgs/development/ocaml-modules/mirage-clock/unix.nix
index 355cffaaa157..3a7eabab6d15 100644
--- a/pkgs/development/ocaml-modules/mirage-clock/unix.nix
+++ b/pkgs/development/ocaml-modules/mirage-clock/unix.nix
@@ -3,7 +3,9 @@
 buildDunePackage {
   pname = "mirage-clock-unix";
 
-  inherit (mirage-clock) version useDune2 src;
+  inherit (mirage-clock) version src;
+
+  duneVersion = "3";
 
   buildInputs = [ dune-configurator ];
 
diff --git a/pkgs/development/ocaml-modules/mirage-device/default.nix b/pkgs/development/ocaml-modules/mirage-device/default.nix
index d233277b7a79..e8a31d1f4046 100644
--- a/pkgs/development/ocaml-modules/mirage-device/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-device/default.nix
@@ -4,13 +4,13 @@ buildDunePackage rec {
   pname = "mirage-device";
   version = "2.0.0";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/mirage/mirage-device/releases/download/v${version}/mirage-device-v${version}.tbz";
     sha256 = "18alxyi6wlxqvb4lajjlbdfkgcajsmklxi9xqmpcz07j51knqa04";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ fmt ocaml_lwt ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/mparser/pcre.nix b/pkgs/development/ocaml-modules/mparser/pcre.nix
index 0f26e140ed87..225036b63492 100644
--- a/pkgs/development/ocaml-modules/mparser/pcre.nix
+++ b/pkgs/development/ocaml-modules/mparser/pcre.nix
@@ -2,10 +2,11 @@
 
 buildDunePackage rec {
   pname = "mparser-pcre";
-  useDune2 = true;
 
   inherit (mparser) src version;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ ocaml_pcre mparser ];
 
   meta = mparser.meta // { description = "PCRE-based regular expressions"; };
diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
index 9bab0482668e..726b60fd4789 100644
--- a/pkgs/development/ocaml-modules/notty/default.nix
+++ b/pkgs/development/ocaml-modules/notty/default.nix
@@ -14,6 +14,8 @@ buildDunePackage rec {
     sha256 = "sha256-dGWfsUBz20Q4mJiRqyTyS++Bqkl9rBbZpn+aHJwgCCQ=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ cppo ];
 
   propagatedBuildInputs = [ lwt uutf ];
diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix b/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
index 75e739959c3c..7e266a15c333 100644
--- a/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
+++ b/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
@@ -6,6 +6,8 @@ buildDunePackage rec {
 
   inherit (ocaml_gettext) src version;
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
 
   propagatedBuildInputs = [ ocaml_gettext ];
@@ -14,5 +16,5 @@ buildDunePackage rec {
 
   checkInputs = [ ounit ];
 
-  meta = builtins.removeAttrs ocaml_gettext.meta  [ "mainProgram" ];
+  meta = builtins.removeAttrs ocaml_gettext.meta [ "mainProgram" ];
 }
diff --git a/pkgs/development/ocaml-modules/ocaml-monadic/default.nix b/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
index 9a6dd1f7cb66..c3fe27519c97 100644
--- a/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
@@ -6,8 +6,6 @@ buildDunePackage rec {
   pname = "ocaml-monadic";
   version = "0.5.0";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "zepalmer";
     repo = pname;
@@ -15,6 +13,8 @@ buildDunePackage rec {
     sha256 = "1ynv3yhdqmkhkgnz6c5kv6ryjcc934sdvw9rhh8rjg2dlzlffgbw";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ ppxlib ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
index 1efcbf382dbf..ee3cb225ec89 100644
--- a/pkgs/development/ocaml-modules/ocamlfuse/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "6nmPXZx38hBGlg+gV9nnlRpPfeSAqDj4zBPcjUNvTRo=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ camlidl ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ camlidl fuse ];
diff --git a/pkgs/development/ocaml-modules/ocf/default.nix b/pkgs/development/ocaml-modules/ocf/default.nix
index 30f589e75613..879fc324d747 100644
--- a/pkgs/development/ocaml-modules/ocf/default.nix
+++ b/pkgs/development/ocaml-modules/ocf/default.nix
@@ -3,7 +3,6 @@
 buildDunePackage rec {
   pname = "ocf";
   version = "0.8.0";
-  useDune2 = true;
   minimalOCamlVersion = "4.03";
   src = fetchFromGitLab {
     domain = "framagit.org";
@@ -13,6 +12,8 @@ buildDunePackage rec {
     sha256 = "sha256:00ap3q5yjqmpk87lxqv1j2wkc7583ynhjr1jjrfn9r0j2h9pfd60";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ yojson ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/ocf/ppx.nix b/pkgs/development/ocaml-modules/ocf/ppx.nix
index 0b1f6998ccad..7538bdeca167 100644
--- a/pkgs/development/ocaml-modules/ocf/ppx.nix
+++ b/pkgs/development/ocaml-modules/ocf/ppx.nix
@@ -4,7 +4,9 @@ buildDunePackage {
   pname = "ocf_ppx";
   minimalOCamlVersion = "4.11";
 
-  inherit (ocf) src version useDune2;
+  inherit (ocf) src version;
+
+  duneVersion = "3";
 
   buildInputs = [ ppxlib ocf ];
 
diff --git a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
index 0db40c254bd0..3b36e87e26a8 100644
--- a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256:0qgasd89ayamgl2rfyxsipznmwa3pjllkyq9qg0g1f41h8ixpsfh";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ ppxlib ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ogg/default.nix b/pkgs/development/ocaml-modules/ogg/default.nix
index c450d6ad1522..ffab5ae1d119 100644
--- a/pkgs/development/ocaml-modules/ogg/default.nix
+++ b/pkgs/development/ocaml-modules/ogg/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.08";
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libogg ];
 
diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
index 18e1975b698d..82ccea8d9dfc 100644
--- a/pkgs/development/ocaml-modules/parmap/default.nix
+++ b/pkgs/development/ocaml-modules/parmap/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.03";
 
+  duneVersion = "3";
+
   buildInputs = [
     dune-configurator
   ];
diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index ca3cc203f968..9d5489464339 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "pcre";
   version = "7.5.0";
 
-  useDune2 = true;
-
   minimalOCamlVersion = "4.12";
 
   src = fetchurl {
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-ZxFC9AtthhccvAZyU/qt+QMBkWHVdIi9D7bFRWwsvRo=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
 
   propagatedBuildInputs = [ pcre ];
diff --git a/pkgs/development/ocaml-modules/portaudio/default.nix b/pkgs/development/ocaml-modules/portaudio/default.nix
index 9a6b450b5c4e..dd7e10f22062 100644
--- a/pkgs/development/ocaml-modules/portaudio/default.nix
+++ b/pkgs/development/ocaml-modules/portaudio/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-rMSE+ta7ughjjCnz4oho1D3VGaAsUlLtxizvxZT0/cQ=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ portaudio ];
 
diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
index d87f6b39efb8..f871dbf5549e 100644
--- a/pkgs/development/ocaml-modules/postgresql/default.nix
+++ b/pkgs/development/ocaml-modules/postgresql/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "postgresql";
   version = "5.0.0";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
@@ -15,6 +13,8 @@ buildDunePackage rec {
     sha256 = "1i4pnh2v00i0s7s9pcwz1x6s4xcd77d08gjjkvy0fmda6mqq6ghn";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ postgresql ];
   buildInputs = [ dune-configurator ];
 
diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
index 7602d7024524..41578bb15919 100644
--- a/pkgs/development/ocaml-modules/pp/default.nix
+++ b/pkgs/development/ocaml-modules/pp/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
     sha256 = "1l1im054pxrkj7zk8m6yj4qfdpxkajpjfvy818ggf0j4nxkaihc5";
   };
 
-  useDune2 = true;
+  duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
   checkInputs = [ ppx_expect ];
diff --git a/pkgs/development/ocaml-modules/ppx_bap/default.nix b/pkgs/development/ocaml-modules/ppx_bap/default.nix
index b1229643ae6a..8f7d9de95c8c 100644
--- a/pkgs/development/ocaml-modules/ppx_bap/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_bap/default.nix
@@ -1,4 +1,5 @@
-{ lib, buildDunePackage
+{ lib
+, buildDunePackage
 , fetchFromGitHub
 , ppx_assert
 , ppx_bench
@@ -26,6 +27,8 @@ buildDunePackage rec {
     sha256 = "1c6rcdp8bicdiwqc2mb59cl9l2vxlp3y8hmnr9x924fq7acly248";
   };
 
+  duneVersion = "3";
+
   buildInputs = [
     ppx_optcomp
     ppx_sexp_value
diff --git a/pkgs/development/ocaml-modules/ppx_blob/default.nix b/pkgs/development/ocaml-modules/ppx_blob/default.nix
index 6248e4e6a945..98e645382179 100644
--- a/pkgs/development/ocaml-modules/ppx_blob/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_blob/default.nix
@@ -4,13 +4,13 @@ buildDunePackage rec {
   pname = "ppx_blob";
   version = "0.7.2";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/johnwhitington/${pname}/releases/download/${version}/ppx_blob-${version}.tbz";
     sha256 = "00haz1cmplk3j9ysh6j656zrldy60585fmlndmfhpd5332mxrfdw";
   };
 
+  duneVersion = "3";
+
   checkInputs = [ alcotest ];
   propagatedBuildInputs = [ ppxlib ];
   doCheck = lib.versionAtLeast ocaml.version "4.08";
diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
index e1c31c3ec28e..14eda5ca2df4 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
@@ -10,6 +10,7 @@
 , ounit2
 , ocaml-migrate-parsetree
 , ocaml-migrate-parsetree-2
+, findlib
 }:
 
 let params =
@@ -32,14 +33,12 @@ buildDunePackage rec {
   pname = "ppx_deriving";
   inherit (params) version;
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/ocaml-ppx/ppx_deriving/releases/download/v${version}/ppx_deriving-v${version}.tbz";
     inherit (params) sha256;
   };
 
-  strictDeps = true;
+  duneVersion = "3";
 
   nativeBuildInputs = [ cppo ];
   buildInputs = [ ppxlib ];
@@ -49,6 +48,7 @@ buildDunePackage rec {
     else ocaml-migrate-parsetree)
     ppx_derivers
     result
+    findlib
   ];
 
   doCheck = lib.versionOlder ocaml.version "5.0";
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
index 5bf70a056507..f4eee424f287 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
@@ -22,6 +22,8 @@ buildDunePackage rec {
     sha256 = "sha256-/22KLQnxu3e2ZSca6ZLxTJDfv/rsmgCUkJnZC0RwRi8";
   };
 
+  duneVersion = "3";
+
   patches = [
     # Ppxlib.0.26.0 compatibility
     # remove when a new version is released
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
index 43cc2992c2a0..108d40e90e30 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
@@ -6,13 +6,13 @@ buildDunePackage rec {
   pname = "ppx_deriving_protobuf";
   version = "3.0.0";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/ocaml-ppx/ppx_deriving_protobuf/releases/download/v${version}/ppx_deriving_protobuf-v${version}.tbz";
     sha256 = "1dc1vxnkd0cnrgac5v3zbaj2lq1d2w8118mp1cmsdxylp06yz1sj";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ cppo ];
   buildInputs = [ ppxlib dune-configurator ];
   propagatedBuildInputs = [ ppx_deriving ];
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix
index 4fef3c0619f3..86db01f1e92e 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix
@@ -25,6 +25,8 @@ buildDunePackage rec {
     inherit (param) sha256;
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ ppxlib ppx_deriving yojson ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
index ee801f6adfd8..1577dda34821 100644
--- a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
   };
 
   minimumOCamlVersion = "4.07";
-  useDune2 = true;
+  duneVersion = "3";
 
   buildInputs = [ ppxlib ];
 
diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
index 120ce1893b27..f38db5b55357 100644
--- a/pkgs/development/ocaml-modules/ppx_import/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_import/default.nix
@@ -32,6 +32,8 @@ buildDunePackage rec {
     inherit (param) sha256;
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     ppxlib
   ];
diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index bc683033eaca..8ec18c2eab37 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -66,7 +66,7 @@ buildDunePackage rec {
   pname = "ppxlib";
   inherit version;
 
-  duneVersion = if param.useDune2 or true then "2" else "1";
+  duneVersion = if param.useDune2 or true then "3" else "1";
 
   src = fetchurl {
     url = "https://github.com/ocaml-ppx/ppxlib/releases/download/${version}/ppxlib-${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/pulseaudio/default.nix b/pkgs/development/ocaml-modules/pulseaudio/default.nix
index 75f5e0f414fb..42b2b381fccf 100644
--- a/pkgs/development/ocaml-modules/pulseaudio/default.nix
+++ b/pkgs/development/ocaml-modules/pulseaudio/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-eG2HS5g3ycDftRDyXGBwPJE7VRnLXNUgcEgNfVm//ds=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ pulseaudio ];
diff --git a/pkgs/development/ocaml-modules/resource-pooling/default.nix b/pkgs/development/ocaml-modules/resource-pooling/default.nix
index 463f8b386f24..d365f3e9b1f4 100644
--- a/pkgs/development/ocaml-modules/resource-pooling/default.nix
+++ b/pkgs/development/ocaml-modules/resource-pooling/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     sha256 = "sha256-GNYPxjMTo7y40y7aQdseuFyeVF/hSCZKXfEaH/WIO9w=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ lwt_log ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/ringo/default.nix b/pkgs/development/ocaml-modules/ringo/default.nix
index 87a64beaa50d..40d9cee160c8 100644
--- a/pkgs/development/ocaml-modules/ringo/default.nix
+++ b/pkgs/development/ocaml-modules/ringo/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-lPb+WrRsmtOow9BX9FW4HoILlsTuuMrVlK0XPcXWZ9U=";
   };
 
+  duneVersion = "3";
+
   minimalOCamlVersion = "4.05";
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/ringo/lwt.nix b/pkgs/development/ocaml-modules/ringo/lwt.nix
index 7fb8fb7054e1..cbadc0788b48 100644
--- a/pkgs/development/ocaml-modules/ringo/lwt.nix
+++ b/pkgs/development/ocaml-modules/ringo/lwt.nix
@@ -6,6 +6,8 @@ buildDunePackage {
 
   minimalOCamlVersion = "4.08";
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     ringo
     lwt
diff --git a/pkgs/development/ocaml-modules/samplerate/default.nix b/pkgs/development/ocaml-modules/samplerate/default.nix
index c101cfc0c279..af66b2e9fe82 100644
--- a/pkgs/development/ocaml-modules/samplerate/default.nix
+++ b/pkgs/development/ocaml-modules/samplerate/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "samplerate";
   version = "0.1.6";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-samplerate";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "0h0i9v9p9n2givv3wys8qrfi1i7vp8kq7lnkf14s7d3m4r8x4wrp";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libsamplerate ];
 
diff --git a/pkgs/development/ocaml-modules/secp256k1/default.nix b/pkgs/development/ocaml-modules/secp256k1/default.nix
index 00233beefd94..4694e5f4e225 100644
--- a/pkgs/development/ocaml-modules/secp256k1/default.nix
+++ b/pkgs/development/ocaml-modules/secp256k1/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     hash = "sha256-22+dZb3MC1W5Qvsz3+IHV1/XiGCRmJHTH+6IW2QX2hU=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ base stdio dune-configurator secp256k1 ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/shine/default.nix b/pkgs/development/ocaml-modules/shine/default.nix
index f6acd6b937b6..7d376481bd3c 100644
--- a/pkgs/development/ocaml-modules/shine/default.nix
+++ b/pkgs/development/ocaml-modules/shine/default.nix
@@ -4,7 +4,7 @@ buildDunePackage rec {
   pname = "shine";
   version = "0.2.3";
 
-  duneVersion = "2";
+  duneVersion = "3";
 
   src = fetchFromGitHub {
     owner = "savonet";
diff --git a/pkgs/development/ocaml-modules/soundtouch/default.nix b/pkgs/development/ocaml-modules/soundtouch/default.nix
index fc79664d06bb..b98d12e80054 100644
--- a/pkgs/development/ocaml-modules/soundtouch/default.nix
+++ b/pkgs/development/ocaml-modules/soundtouch/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-81Mhk4PZx4jGrVIevzMslvVbKzipzDzHWnbtOjeZCI8=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ soundtouch ];
 
diff --git a/pkgs/development/ocaml-modules/speex/default.nix b/pkgs/development/ocaml-modules/speex/default.nix
index 1bf5f308ecf2..ff2eb214eff6 100644
--- a/pkgs/development/ocaml-modules/speex/default.nix
+++ b/pkgs/development/ocaml-modules/speex/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "speex";
   version = "0.4.1";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-speex";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "0p4ip37kihlz9qy604llak2kzd00g45ix1yiihnrri2nm01scfab";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ogg speex.dev ];
 
diff --git a/pkgs/development/ocaml-modules/srt/default.nix b/pkgs/development/ocaml-modules/srt/default.nix
index 2755b06d9c71..3d345169377c 100644
--- a/pkgs/development/ocaml-modules/srt/default.nix
+++ b/pkgs/development/ocaml-modules/srt/default.nix
@@ -15,6 +15,8 @@ buildDunePackage rec {
     sha256 = "sha256-rnM50IzeiKOrpFf79jTHp+fXn0tdx+vrLuD3kzqLh5g=";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ posix-socket srt ];
 
diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
index 7eca606f93fc..b0f4814f2fb4 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -19,6 +19,8 @@ buildDunePackage rec {
     sha256 = "sha256-Ws7QZOvZVy0QixMiBFJZEOnYzYlCWrZ1d95gOp/a5a0=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ openssl ];
diff --git a/pkgs/development/ocaml-modules/taglib/default.nix b/pkgs/development/ocaml-modules/taglib/default.nix
index 95b5ae04578f..48bc606e7d89 100644
--- a/pkgs/development/ocaml-modules/taglib/default.nix
+++ b/pkgs/development/ocaml-modules/taglib/default.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.05.0"; # Documented version 4.02.0. 4.05.0 actually required.
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ taglib zlib ];
diff --git a/pkgs/development/ocaml-modules/unstrctrd/default.nix b/pkgs/development/ocaml-modules/unstrctrd/default.nix
index 104cabfd0fae..f9e287e21620 100644
--- a/pkgs/development/ocaml-modules/unstrctrd/default.nix
+++ b/pkgs/development/ocaml-modules/unstrctrd/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
     sha256 = "0mjm4v7kk75iwwsfnpmxc3bsl8aisz53y7z21sykdp60f4rxnah7";
   };
 
-  useDune2 = true;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     angstrom
diff --git a/pkgs/development/ocaml-modules/uri/default.nix b/pkgs/development/ocaml-modules/uri/default.nix
index f669a98c4def..2a2eb448ab3e 100644
--- a/pkgs/development/ocaml-modules/uri/default.nix
+++ b/pkgs/development/ocaml-modules/uri/default.nix
@@ -7,13 +7,13 @@ buildDunePackage rec {
   pname = "uri";
   version = "4.2.0";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
     sha256 = "0szifda6yism5vn5jdizkha3ad0xk6zw4xgfl8g77dnv83ci7h65";
   };
 
+  duneVersion = "3";
+
   checkInputs = [ ounit ];
   propagatedBuildInputs = [ angstrom stringext ];
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/uri/sexp.nix b/pkgs/development/ocaml-modules/uri/sexp.nix
index ba970b1d6c51..61aa01fad8ba 100644
--- a/pkgs/development/ocaml-modules/uri/sexp.nix
+++ b/pkgs/development/ocaml-modules/uri/sexp.nix
@@ -6,7 +6,9 @@ else
 
 buildDunePackage {
   pname = "uri-sexp";
-  inherit (uri) version useDune2 src meta;
+  inherit (uri) version src meta;
+
+  duneVersion = "3";
 
   checkInputs = [ ounit ];
   propagatedBuildInputs = [ ppx_sexp_conv sexplib0 uri ];
diff --git a/pkgs/development/ocaml-modules/visitors/default.nix b/pkgs/development/ocaml-modules/visitors/default.nix
index 42c077e24a87..55da879c0bfa 100644
--- a/pkgs/development/ocaml-modules/visitors/default.nix
+++ b/pkgs/development/ocaml-modules/visitors/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "visitors";
   version = "20210608";
 
-  useDune2 = true;
-
   minimumOCamlVersion = "4.08";
 
   src = fetchFromGitLab {
@@ -16,6 +14,8 @@ buildDunePackage rec {
     sha256 = "1p75x5yqwbwv8yb2gz15rfl3znipy59r45d1f4vcjdghhjws6q2a";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ ppxlib ppx_deriving result ];
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/vlq/default.nix b/pkgs/development/ocaml-modules/vlq/default.nix
index 41991cbf7486..2143bd94be3c 100644
--- a/pkgs/development/ocaml-modules/vlq/default.nix
+++ b/pkgs/development/ocaml-modules/vlq/default.nix
@@ -11,7 +11,7 @@ buildDunePackage rec {
     sha256 = "02wr9ph4q0nxmqgbc67ydf165hmrdv9b655krm2glc3ahb6larxi";
   };
 
-  useDune2 = true;
+  duneVersion = "3";
 
   buildInputs = [ dune-configurator ];
 
diff --git a/pkgs/development/ocaml-modules/xmlplaylist/default.nix b/pkgs/development/ocaml-modules/xmlplaylist/default.nix
index a30172573506..a9f4b3aa2407 100644
--- a/pkgs/development/ocaml-modules/xmlplaylist/default.nix
+++ b/pkgs/development/ocaml-modules/xmlplaylist/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "xmlplaylist";
   version = "0.1.5";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-xmlplaylist";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "1x5lbwkr2ip00x8vyfbl8936yy79j138vx8a16ix7g9p2j5qsfcq";
   };
 
+  duneVersion = "3";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ xmlm ];
 
diff --git a/pkgs/development/tools/ocaml/ocaml-top/default.nix b/pkgs/development/tools/ocaml/ocaml-top/default.nix
index 18ea26ca22a8..9b524d4b6e84 100644
--- a/pkgs/development/tools/ocaml/ocaml-top/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-top/default.nix
@@ -11,6 +11,8 @@ with ocamlPackages; buildDunePackage rec {
     hash = "sha256-xmPGGB/zUpfeAxUIhR1PhfoESAJq7sTpqHuf++EH3Lw=";
   };
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ ocp-build ];
   buildInputs = [ ncurses lablgtk3-sourceview3 ocp-index ];
 
diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
index 325ab8227b72..673d759d773e 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/generic.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
@@ -28,9 +28,7 @@ buildDunePackage {
 
   minimumOCamlVersion = "4.08";
 
-  useDune2 = true;
-
-  strictDeps = true;
+  duneVersion = "3";
 
   nativeBuildInputs = [
     menhir
diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
index 0be4d4a9574c..8fb8702213c3 100644
--- a/pkgs/tools/typesetting/tex/advi/default.nix
+++ b/pkgs/tools/typesetting/tex/advi/default.nix
@@ -34,8 +34,6 @@ ocamlPackages.buildDunePackage rec {
   pname = "advi";
   version = "2.0.0";
 
-  useDune2 = true;
-
   minimalOCamlVersion = "4.11";
 
   src = fetchurl {
@@ -43,6 +41,14 @@ ocamlPackages.buildDunePackage rec {
     hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
   };
 
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
+      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"
+  '';
+
+  duneVersion = "3";
+
   nativeBuildInputs = [ fake-opam kpsexpand makeWrapper texlive.combined.scheme-medium which ];
   buildInputs = with ocamlPackages; [ camlimages ghostscriptX graphics ];
 
