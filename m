From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] perlPackages: Use https where possible
Date: Mon, 22 Aug 2022 09:37:53 +0000
Message-ID: <187842.patch.6bc379f63597@nixpkgs.nixlore.dev>
In-Reply-To: <187842@nixpkgs.nixlore.dev>
References: <187842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187842/commits/6bc379f63597bf4809d18af40655032560ed08df
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 246 +++++++++++++++----------------
 1 file changed, 123 insertions(+), 123 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f0f47f3c2d82..b2081a376a73 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -468,7 +468,7 @@ let
     doCheck = false; # does an DNS lookup
     meta = {
       description = "Simple DNS resolver with caching";
-      homepage = "http://github.com/potyl/perl-AnyEvent-CacheDNS";
+      homepage = "https://github.com/potyl/perl-AnyEvent-CacheDNS";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -690,7 +690,7 @@ let
     '';
     meta = {
       description = "Cluster administration tool";
-      homepage = "http://github.com/duncs/clusterssh/wiki";
+      homepage = "https://github.com/duncs/clusterssh/wiki";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "cssh";
     };
@@ -818,7 +818,7 @@ let
     '';
     meta = {
       description = "A lyrics and chords formatting program";
-      homepage = "http://www.chordpro.org";
+      homepage = "https://www.chordpro.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "chordpro";
     };
@@ -1389,7 +1389,7 @@ let
     };
     meta = {
       description = "Lexically disable autovivification";
-      homepage = "http://search.cpan.org/dist/autovivification";
+      homepage = "https://search.cpan.org/dist/autovivification";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -1625,7 +1625,7 @@ let
     propagatedBuildInputs = [ ClassLoad DirSelf FileShareDir ModulePluggable MooseXGetopt namespaceclean  ];
     meta = {
       description = "Plain text training material for bots like Hailo and AI::MegaHAL";
-      homepage = "http://metacpan.org/release/Bot-Training";
+      homepage = "https://metacpan.org/release/Bot-Training";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "bot-training";
     };
@@ -1642,7 +1642,7 @@ let
     propagatedBuildInputs = [ BotTraining ];
     meta = {
       description = "Provide megahal.trn via Bot::Training";
-      homepage = "http://metacpan.org/release/Bot-Training-MegaHAL";
+      homepage = "https://metacpan.org/release/Bot-Training-MegaHAL";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -1658,7 +1658,7 @@ let
     propagatedBuildInputs = [ BotTraining ];
     meta = {
       description = "Provide starcraft.trn via Bot::Training";
-      homepage = "http://metacpan.org/release/Bot-Training-StarCraft";
+      homepage = "https://metacpan.org/release/Bot-Training-StarCraft";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -1721,7 +1721,7 @@ let
     buildInputs = [ ExtUtilsDepends ];
     meta = {
       description = "Helper functions for op tree manipulation";
-      homepage = "http://search.cpan.org/dist/B-Utils";
+      homepage = "https://search.cpan.org/dist/B-Utils";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -2217,7 +2217,7 @@ let
     propagatedBuildInputs = [ CatalystPluginStaticSimple ClassAccessor FileSlurp JSONXS ListMoreUtils PodPOMViewTOC XMLSimple ];
     meta = {
       description = "Serves PODs right from your Catalyst application";
-      homepage = "http://search.cpan.org/dist/Catalyst-Controller-POD";
+      homepage = "https://search.cpan.org/dist/Catalyst-Controller-POD";
       license = with lib.licenses; [ bsd3 ];
     };
   };
@@ -2307,7 +2307,7 @@ let
     propagatedBuildInputs = [ CatalystRuntime DateTime ];
     meta = {
       description = "Request logging from within Catalyst";
-      homepage = "http://metacpan.org/release/Catalyst-Plugin-AccessLog";
+      homepage = "https://metacpan.org/release/Catalyst-Plugin-AccessLog";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -3507,7 +3507,7 @@ let
     doCheck = !stdenv.isDarwin;
     meta = {
       description = "Copy and paste with any OS";
-      homepage = "http://metacpan.org/release/Clipboard";
+      homepage = "https://metacpan.org/release/Clipboard";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -3842,7 +3842,7 @@ let
     propagatedBuildInputs = [ IOStringy ];
     meta = {
       description = "A module for reading .ini-style configuration files";
-      homepage = "http://metacpan.org/release/Config-IniFiles";
+      homepage = "https://metacpan.org/release/Config-IniFiles";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = teams.deshaw.members;
     };
@@ -4733,7 +4733,7 @@ let
     };
     meta = {
       description = "Perl extension for the RIPEMD-160 Hash function";
-      homepage = "http://wiki.github.com/toddr/Crypt-RIPEMD160";
+      homepage = "https://wiki.github.com/toddr/Crypt-RIPEMD160";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = [ maintainers.sgo ];
     };
@@ -4965,7 +4965,7 @@ let
     propagatedBuildInputs = [ DigestHMAC DigestSHA3 Moo TypeTiny namespaceautoclean strictures ];
     meta = {
       description = "The PBKDF2 password hash algorithm";
-      homepage = "http://metacpan.org/release/Crypt-PBKDF2";
+      homepage = "https://metacpan.org/release/Crypt-PBKDF2";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = [ maintainers.sgo ];
     };
@@ -5053,7 +5053,7 @@ let
     perlPreHook = lib.optionalString (stdenv.isi686 || stdenv.isDarwin) "export LD=$CC";
     meta = {
       description = "XS based CSS minifier";
-      homepage = "http://metacpan.org/release/CSS-Minifier-XS";
+      homepage = "https://metacpan.org/release/CSS-Minifier-XS";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -5336,7 +5336,7 @@ let
     buildInputs = [ TestBits ];
     meta = {
       description = "Pack and unpack big-endian IEEE754 floats and doubles";
-      homepage = "http://metacpan.org/release/Data-IEEE754";
+      homepage = "https://metacpan.org/release/Data-IEEE754";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -5500,7 +5500,7 @@ let
     };
     meta = {
       description = "Modules that serialize data structures";
-      homepage = "http://metacpan.org/release/Data-Serializer";
+      homepage = "https://metacpan.org/release/Data-Serializer";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -5557,7 +5557,7 @@ let
     propagatedBuildInputs = [ Moose PathClass namespaceclean ];
     meta = {
       description = "N at a time iteration API";
-      homepage = "http://metacpan.org/release/Data-Stream-Bulk";
+      homepage = "https://metacpan.org/release/Data-Stream-Bulk";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -6049,7 +6049,7 @@ let
     propagatedBuildInputs = [ DateTime ];
     meta = {
       description = "Parse and format RFC3339 datetime strings";
-      homepage = "http://search.cpan.org/dist/DateTime-Format-RFC3339";
+      homepage = "https://search.cpan.org/dist/DateTime-Format-RFC3339";
       license = with lib.licenses; [ cc0 ];
     };
   };
@@ -6426,7 +6426,7 @@ let
 
     meta = {
       description = "DBI PostgreSQL interface";
-      homepage = "http://search.cpan.org/dist/DBD-Pg";
+      homepage = "https://search.cpan.org/dist/DBD-Pg";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       platforms = lib.platforms.unix;
     };
@@ -6521,7 +6521,7 @@ let
     '';
     meta = {
       description = "Database independent interface for Perl";
-      homepage = "http://dbi.perl.org";
+      homepage = "https://dbi.perl.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -6645,7 +6645,7 @@ let
     propagatedBuildInputs = [ DBIxClass JSONMaybeXS YAML ];
     meta = {
       description = "Inflators to serialize data structures for DBIx::Class";
-      homepage = "http://metacpan.org/release/DBIx-Class-InflateColumn-Serializer";
+      homepage = "https://metacpan.org/release/DBIx-Class-InflateColumn-Serializer";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = [ maintainers.sgo ];
     };
@@ -6937,7 +6937,7 @@ let
     };
     meta = {
       description = "An object representing a stack trace";
-      homepage = "http://metacpan.org/release/Devel-StackTrace";
+      homepage = "https://metacpan.org/release/Devel-StackTrace";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -7004,7 +7004,7 @@ let
     };
     meta = {
       description = "Keyed-Hashing for Message Authentication";
-      homepage = "http://metacpan.org/release/Digest-HMAC";
+      homepage = "https://metacpan.org/release/Digest-HMAC";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7125,7 +7125,7 @@ let
     propagatedBuildInputs = [ Moo PathTiny ];
     meta = {
       description = "Treat a directory and a manifest file as a hash/dictionary of keys to texts or blobs";
-      homepage = "http://metacpan.org/release/Dir-Manifest";
+      homepage = "https://metacpan.org/release/Dir-Manifest";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -7169,7 +7169,7 @@ let
     propagatedBuildInputs = [ ModuleRuntime ];
     meta = {
       description = "Declare version conflicts for your dist";
-      homepage = "http://metacpan.org/release/Dist-CheckConflicts";
+      homepage = "https://metacpan.org/release/Dist-CheckConflicts";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7190,7 +7190,7 @@ let
     doCheck = false;
     meta = {
       description = "Distribution builder; installer not included!";
-      homepage = "http://dzil.org";
+      homepage = "https://dzil.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "dzil";
     };
@@ -7208,7 +7208,7 @@ let
     doCheck = false; /* fails with 'open3: exec of .. perl .. failed: Argument list too long at .../TAP/Parser/Iterator/Process.pm line 165.' */
     meta = {
       description = "Test your dist with every testing plugin conceivable";
-      homepage = "http://metacpan.org/release/Dist-Zilla-PluginBundle-TestingMania";
+      homepage = "https://metacpan.org/release/Dist-Zilla-PluginBundle-TestingMania";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7302,7 +7302,7 @@ let
     propagatedBuildInputs = [ DistZilla ];
     meta = {
       description = "Release tests for your changelog";
-      homepage = "http://metacpan.org/release/Dist-Zilla-Plugin-Test-CPAN-Changes";
+      homepage = "https://metacpan.org/release/Dist-Zilla-Plugin-Test-CPAN-Changes";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7318,7 +7318,7 @@ let
     propagatedBuildInputs = [ DistZilla ];
     meta = {
       description = "Validate your CPAN META.json files";
-      homepage = "http://p3rl.org/Dist::Zilla::Plugin::Test::CPAN::Meta::JSON";
+      homepage = "https://p3rl.org/Dist::Zilla::Plugin::Test::CPAN::Meta::JSON";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -7491,7 +7491,7 @@ let
     propagatedBuildInputs = [ DistZilla ];
     meta = {
       description = "Release tests for unused variables";
-      homepage = "http://metacpan.org/release/Dist-Zilla-Plugin-Test-UnusedVars";
+      homepage = "https://metacpan.org/release/Dist-Zilla-Plugin-Test-UnusedVars";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7962,7 +7962,7 @@ let
     propagatedBuildInputs = [ NetIDNEncode ];
     meta = {
       description = "Encode plugin for Punycode (RFC 3492)";
-      homepage = "http://search.cpan.org/dist/Encode-Punycode";
+      homepage = "https://search.cpan.org/dist/Encode-Punycode";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7990,7 +7990,7 @@ let
     };
     meta = {
       description = "Perl module that imports environment variables as scalars or arrays";
-      homepage = "http://search.cpan.org/dist/Env";
+      homepage = "https://search.cpan.org/dist/Env";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -8056,7 +8056,7 @@ let
     buildInputs = [ TestFatal TestRequires ];
     meta = {
       description = "Safely and cleanly create closures via string eval";
-      homepage = "http://metacpan.org/release/Eval-Closure";
+      homepage = "https://metacpan.org/release/Eval-Closure";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -8071,7 +8071,7 @@ let
     propagatedBuildInputs = [ ArchiveZip ];
     meta = {
       description = "Create a new file in the Excel 2007+ XLSX format";
-      homepage = "http://jmcnamara.github.com/excel-writer-xlsx";
+      homepage = "https://jmcnamara.github.com/excel-writer-xlsx";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "extract_vba";
     };
@@ -8573,7 +8573,7 @@ let
     };
     meta = {
       description = "Run many filetest checks on a tree";
-      homepage = "http://search.cpan.org/dist/File-CheckTree";
+      homepage = "https://search.cpan.org/dist/File-CheckTree";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -8678,7 +8678,7 @@ let
     propagatedBuildInputs = [ ClassXSAccessor ];
     meta = {
       description = "An object oriented File::Find replacement";
-      homepage = "http://metacpan.org/release/File-Find-Object";
+      homepage = "https://metacpan.org/release/File-Find-Object";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -8697,7 +8697,7 @@ let
     '';
     meta = {
       description = "Alternative interface to File::Find::Object";
-      homepage = "http://www.shlomifish.org/open-source/projects/File-Find-Object";
+      homepage = "https://www.shlomifish.org/open-source/projects/File-Find-Object";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "findorule";
     };
@@ -9441,7 +9441,7 @@ let
     propagatedBuildInputs = [ ClassXSAccessor ExceptionClass PathTiny ];
     meta = {
       description = "Verify solutions for solitaire games";
-      homepage = "http://metacpan.org/release/Games-Solitaire-Verify";
+      homepage = "https://metacpan.org/release/Games-Solitaire-Verify";
       license = with lib.licenses; [ mit ];
       mainProgram = "verify-solitaire-solution";
     };
@@ -9534,7 +9534,7 @@ let
     buildInputs = [ PathClass TestFatal TestNumberDelta ];
     meta = {
       description = "Perl API for MaxMind's GeoIP2 web services and databases";
-      homepage = "http://metacpan.org/release/GeoIP2";
+      homepage = "https://metacpan.org/release/GeoIP2";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "web-service-request";
     };
@@ -10180,7 +10180,7 @@ let
     '';
     meta = {
       description = "A pluggable Markov engine analogous to MegaHAL";
-      homepage = "http://hailo.org";
+      homepage = "https://hailo.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "hailo";
     };
@@ -10435,7 +10435,7 @@ let
     propagatedBuildInputs = [ IPCRun URI constant-defer ];
     meta = {
       description = "HTML to text formatting using external programs";
-      homepage = "http://user42.tuxfamily.org/html-formatexternal/index.html";
+      homepage = "https://user42.tuxfamily.org/html-formatexternal/index.html";
       license = with lib.licenses; [ gpl3Plus ];
     };
   };
@@ -10557,7 +10557,7 @@ let
     propagatedBuildInputs = [ CGIPSGI HTMLMason ];
     meta = {
       description = "PSGI handler for HTML::Mason";
-      homepage = "http://search.cpan.org/dist/HTML-Mason-PSGIHandler";
+      homepage = "https://search.cpan.org/dist/HTML-Mason-PSGIHandler";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -10715,7 +10715,7 @@ let
     buildInputs = [ TestException ];
     meta = {
       description = "(X)HTML validation in a Perl object";
-      homepage = "http://github.com/petdance/html-tidy";
+      homepage = "https://github.com/petdance/html-tidy";
       license = with lib.licenses; [ artistic2 ];
       mainProgram = "webtidy";
     };
@@ -11282,7 +11282,7 @@ let
     buildInputs = [ ModuleBuild ];
     meta = {
       description = "A library to extract height/width from images";
-      homepage = "http://search.cpan.org/dist/Image-Size";
+      homepage = "https://search.cpan.org/dist/Image-Size";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "imgsize";
     };
@@ -11695,7 +11695,7 @@ let
     installPhase = "make install";
     meta = {
       description = "Change and print terminal line settings";
-      homepage = "http://wiki.github.com/toddr/IO-Stty";
+      homepage = "https://wiki.github.com/toddr/IO-Stty";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -11847,7 +11847,7 @@ let
     };
     meta = {
       description = "Common utilities for IRC-related tasks";
-      homepage = "http://metacpan.org/release/IRC-Utils";
+      homepage = "https://metacpan.org/release/IRC-Utils";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = with maintainers; [ sgo ];
     };
@@ -11980,7 +11980,7 @@ let
     perlPreHook = lib.optionalString (stdenv.isi686 || stdenv.isDarwin) "export LD=$CC";
     meta = {
       description = "XS based JavaScript minifier";
-      homepage = "http://metacpan.org/release/JavaScript-Minifier-XS";
+      homepage = "https://metacpan.org/release/JavaScript-Minifier-XS";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -12415,7 +12415,7 @@ let
     propagatedBuildInputs = [ LinguaENInflectNumber LinguaENNumberIsOrdinal LinguaENTagger ];
     meta = {
       description = "Inflect short English Phrases";
-      homepage = "http://metacpan.org/release/Lingua-EN-Inflect-Phrase";
+      homepage = "https://metacpan.org/release/Lingua-EN-Inflect-Phrase";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -12431,7 +12431,7 @@ let
     propagatedBuildInputs = [ LinguaENFindNumber ];
     meta = {
       description = "Detect if English number is ordinal or cardinal";
-      homepage = "http://metacpan.org/release/Lingua-EN-Number-IsOrdinal";
+      homepage = "https://metacpan.org/release/Lingua-EN-Number-IsOrdinal";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -12746,7 +12746,7 @@ let
     propagatedBuildInputs = [ ModuleImplementation ];
     meta = {
       description = "Provide the stuff missing in List::Util";
-      homepage = "http://metacpan.org/release/List-SomeUtils";
+      homepage = "https://metacpan.org/release/List-SomeUtils";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -12838,7 +12838,7 @@ let
     };
     meta = {
       description = "Use other catalog formats in Maketext";
-      homepage = "http://search.cpan.org/dist/Locale-Maketext-Lexicon";
+      homepage = "https://search.cpan.org/dist/Locale-Maketext-Lexicon";
       license = with lib.licenses; [ mit ];
       mainProgram = "xgettext.pl";
     };
@@ -13808,7 +13808,7 @@ let
     propagatedBuildInputs = [ MathInt64 ];
     meta = {
       description = "Manipulate 128 bits integers in Perl";
-      homepage = "http://metacpan.org/release/Math-Int128";
+      homepage = "https://metacpan.org/release/Math-Int128";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       broken = stdenv.is32bit; # compiler doesn't support a 128-bit integer type
     };
@@ -13823,7 +13823,7 @@ let
     };
     meta = {
       description = "Manipulate 64 bits integers in Perl";
-      homepage = "http://metacpan.org/release/Math-Int64";
+      homepage = "https://metacpan.org/release/Math-Int64";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -13937,7 +13937,7 @@ let
     buildInputs = [ TestNoWarnings ];
     meta = {
       description = "Perl interface to the ISAAC PRNG algorithm";
-      homepage = "http://search.cpan.org/dist/Math-Random-ISAAC";
+      homepage = "https://search.cpan.org/dist/Math-Random-ISAAC";
       license = with lib.licenses; [ publicDomain mit artistic2 gpl3 ];
     };
   };
@@ -14000,7 +14000,7 @@ let
     propagatedBuildInputs = [ DataDumperConcise DateTime ListAllUtils MooXStrictConstructor ];
     meta = {
       description = "Code shared by the MaxMind DB reader and writer modules";
-      homepage = "http://metacpan.org/release/MaxMind-DB-Common";
+      homepage = "https://metacpan.org/release/MaxMind-DB-Common";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -14016,7 +14016,7 @@ let
     buildInputs = [ PathClass TestBits TestFatal TestNumberDelta TestRequires ];
     meta = {
       description = "Read MaxMind DB files and look up IP addresses";
-      homepage = "http://metacpan.org/release/MaxMind-DB-Reader";
+      homepage = "https://metacpan.org/release/MaxMind-DB-Reader";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -14032,7 +14032,7 @@ let
     buildInputs = [ NetWorks PathClass TestFatal TestNumberDelta TestRequires ];
     meta = {
       description = "Fast XS implementation of MaxMind DB reader";
-      homepage = "http://metacpan.org/release/MaxMind-DB-Reader-XS";
+      homepage = "https://metacpan.org/release/MaxMind-DB-Reader-XS";
       license = with lib.licenses; [ artistic2 ];
       broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/perl534Packages.MaxMindDBReaderXS.x86_64-darwin
     };
@@ -14050,7 +14050,7 @@ let
     hardeningDisable = [ "format" ];
     meta = {
       description = "Create MaxMind DB database files";
-      homepage = "http://metacpan.org/release/MaxMind-DB-Writer";
+      homepage = "https://metacpan.org/release/MaxMind-DB-Writer";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/perl534Packages.MaxMindDBWriter.x86_64-darwin
     };
@@ -14644,7 +14644,7 @@ let
     propagatedBuildInputs = [ ModuleRuntime TryTiny ];
     meta = {
       description = "Loads one of several alternate underlying implementations for a module";
-      homepage = "http://metacpan.org/release/Module-Implementation";
+      homepage = "https://metacpan.org/release/Module-Implementation";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -14752,7 +14752,7 @@ let
     propagatedBuildInputs = [ ModuleInstall PodMarkdown ];
     meta = {
       description = "Create README.mkdn from POD";
-      homepage = "http://search.cpan.org/dist/Module-Install-ReadmeMarkdownFromPod";
+      homepage = "https://search.cpan.org/dist/Module-Install-ReadmeMarkdownFromPod";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = [ maintainers.sgo ];
     };
@@ -15335,7 +15335,7 @@ let
     };
     meta = {
       description = "Portably create pipe() or pipe-like handles, one way or another";
-      homepage = "http://search.cpan.org/dist/IO-Pipely";
+      homepage = "https://search.cpan.org/dist/IO-Pipely";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -15449,7 +15449,7 @@ let
     buildInputs = [ Moo ];
     meta = {
       description = "Turn your Moo class into singleton";
-      homepage = "http://search.cpan.org/dist/MooX-Singleton";
+      homepage = "https://search.cpan.org/dist/MooX-Singleton";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -15539,7 +15539,7 @@ let
     propagatedBuildInputs = [ Moose ];
     meta = {
       description = "Abstract base classes for Moose";
-      homepage = "http://metacpan.org/release/MooseX-ABC";
+      homepage = "https://metacpan.org/release/MooseX-ABC";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -15705,7 +15705,7 @@ let
     propagatedBuildInputs = [ EnvSanctify FileHomeDir PerlDestructLevel XMLTwig ];
     meta = {
       description = "Generate suppressions, analyse and test any command with valgrind";
-      homepage = "http://search.cpan.org/dist/Test-Valgrind";
+      homepage = "https://search.cpan.org/dist/Test-Valgrind";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -15929,7 +15929,7 @@ let
     propagatedBuildInputs = [ Moose namespaceautoclean ];
     meta = {
       description = "Mark overload code symbols as methods";
-      homepage = "http://metacpan.org/release/MooseX-MarkAsMethods";
+      homepage = "https://metacpan.org/release/MooseX-MarkAsMethods";
       license = with lib.licenses; [ lgpl21 ];
     };
   };
@@ -15961,7 +15961,7 @@ let
     propagatedBuildInputs = [ ListMoreUtils Moose ];
     meta = {
       description = "Easy subclassing of non-Moose classes";
-      homepage = "http://metacpan.org/release/MooseX-NonMoose";
+      homepage = "https://metacpan.org/release/MooseX-NonMoose";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -16113,7 +16113,7 @@ let
     propagatedBuildInputs = [ Moose namespaceautoclean ];
     meta = {
       description = "Make your object constructors blow up on unknown attributes";
-      homepage = "http://metacpan.org/release/MooseX-StrictConstructor";
+      homepage = "https://metacpan.org/release/MooseX-StrictConstructor";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -16499,7 +16499,7 @@ let
     propagatedBuildInputs = [ BHooksEndOfScope PackageStash ];
     meta = {
       description = "Keep imports and functions out of your namespace";
-      homepage = "http://search.cpan.org/dist/namespace-clean";
+      homepage = "https://search.cpan.org/dist/namespace-clean";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -16758,7 +16758,7 @@ let
 
     meta = {
       description = "Extension for the DBus bindings";
-      homepage = "http://www.freedesktop.org/wiki/Software/dbus";
+      homepage = "https://www.freedesktop.org/wiki/Software/dbus";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -17037,7 +17037,7 @@ let
     buildInputs = [ Test2Suite TestUseAllModules ];
     meta = {
       description = "Understand and manipulate IP netmasks";
-      homepage = "http://search.cpan.org/~jmaslak/Net-Netmask";
+      homepage = "https://search.cpan.org/~jmaslak/Net-Netmask";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -17293,7 +17293,7 @@ let
     preCheck = "export HOME=$TMPDIR";
     meta = {
       description = "Perl client interface to SSH";
-      homepage = "http://search.cpan.org/dist/Net-SSH-Perl";
+      homepage = "https://search.cpan.org/dist/Net-SSH-Perl";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -17757,7 +17757,7 @@ let
     propagatedBuildInputs = [ PackageStash ParamsUtil SubInstall SubName ];
     meta = {
       description = "Manage deprecation warnings for your distribution";
-      homepage = "http://metacpan.org/release/Package-DeprecationManager";
+      homepage = "https://metacpan.org/release/Package-DeprecationManager";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -17922,7 +17922,7 @@ let
     buildInputs = [ Specio Test2PluginNoWarnings Test2Suite TestWithoutModule ];
     meta = {
       description = "Build an optimized subroutine parameter validator once, use it forever";
-      homepage = "http://metacpan.org/release/Params-ValidationCompiler";
+      homepage = "https://metacpan.org/release/Params-ValidationCompiler";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -18293,7 +18293,7 @@ let
 
     meta = {
       description = "Perl Data Language";
-      homepage = "http://pdl.perl.org";
+      homepage = "https://pdl.perl.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "pdl2";
       platforms = lib.platforms.linux;
@@ -18388,7 +18388,7 @@ let
     propagatedBuildInputs = [ PerlCritic Readonly namespaceautoclean ];
     meta = {
       description = "Policies for Perl::Critic concerned with using Moose";
-      homepage = "http://metacpan.org/release/Perl-Critic-Moose";
+      homepage = "https://metacpan.org/release/Perl-Critic-Moose";
       license = with lib.licenses; [ artistic1 ]];
     };
   };
@@ -18417,7 +18417,7 @@ let
     propagatedBuildInputs = [ IOString ListMoreUtils PPI PerlCritic PodMinimumVersion ];
     meta = {
       description = "Some add-on policies for Perl::Critic";
-      homepage = "http://user42.tuxfamily.org/perl-critic-pulp/index.html";
+      homepage = "https://user42.tuxfamily.org/perl-critic-pulp/index.html";
       license = with lib.licenses; [ gpl3Plus ];
     };
   };
@@ -18537,7 +18537,7 @@ let
     propagatedBuildInputs = [ ConvertASN1 ];
     meta = {
       description = "LDAP client library";
-      homepage = "http://ldap.perl.org";
+      homepage = "https://ldap.perl.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = teams.deshaw.members;
     };
@@ -18840,7 +18840,7 @@ let
     propagatedBuildInputs = [ IOString PodParser ];
     meta = {
       description = "Determine minimum Perl version of POD directives";
-      homepage = "http://user42.tuxfamily.org/pod-minimumversion/index.html";
+      homepage = "https://user42.tuxfamily.org/pod-minimumversion/index.html";
       license = with lib.licenses; [ free ];
       mainProgram = "pod-minimumversion";
     };
@@ -18890,7 +18890,7 @@ let
     };
     meta = {
       description = "Reusable tests for POE::Loop authors";
-      homepage = "http://search.cpan.org/dist/POE-Test-Loops";
+      homepage = "https://search.cpan.org/dist/POE-Test-Loops";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = teams.deshaw.members;
       mainProgram = "poe-gen-tests";
@@ -19412,7 +19412,7 @@ let
     propagatedBuildInputs = [ PodParser ];
     meta = {
       description = "Convert Pod data to formatted Latex";
-      homepage = "http://github.com/timj/perl-Pod-LaTeX/tree/master";
+      homepage = "https://github.com/timj/perl-Pod-LaTeX/tree/master";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "pod2latex";
     };
@@ -19446,7 +19446,7 @@ let
     propagatedBuildInputs = [ FileFindIterator FileHomeDir IPCRun PodParser constant-defer libintl-perl ];
     meta = {
       description = "Check POD L<> link references";
-      homepage = "http://user42.tuxfamily.org/podlinkcheck/index.html";
+      homepage = "https://user42.tuxfamily.org/podlinkcheck/index.html";
       license = with lib.licenses; [ gpl3Plus ];
     };
   };
@@ -19838,7 +19838,7 @@ let
     };
     meta = {
       description = "Base class for parsing regexes";
-      homepage = "http://wiki.github.com/toddr/Regexp-Parser";
+      homepage = "https://wiki.github.com/toddr/Regexp-Parser";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -19880,7 +19880,7 @@ let
     buildInputs = [ TestLongString TestWWWMechanize TestWWWMechanizeCGI ];
     meta = {
       description = "Utility functions for REST applications";
-      homepage = "http://jaldhar.github.com/REST-Utils";
+      homepage = "https://jaldhar.github.com/REST-Utils";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -19896,7 +19896,7 @@ let
     doCheck = false;
     meta = {
       description = "Data, client and server classes for XML-RPC";
-      homepage = "http://github.com/rjray/rpc-xml";
+      homepage = "https://github.com/rjray/rpc-xml";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "make_method";
     };
@@ -20091,7 +20091,7 @@ let
     };
     meta = {
       description = "Act on upper scopes";
-      homepage = "http://search.cpan.org/dist/Scope-Upper";
+      homepage = "https://search.cpan.org/dist/Scope-Upper";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -20497,7 +20497,7 @@ let
     propagatedBuildInputs = [ CryptRC4 DigestPerlMD5 IOStringy OLEStorage_Lite ];
     meta = {
       description = "Read information from an Excel file";
-      homepage = "http://github.com/runrig/spreadsheet-parseexcel";
+      homepage = "https://github.com/runrig/spreadsheet-parseexcel";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -20750,7 +20750,7 @@ let
     propagatedBuildInputs = [ ListMoreUtils ];
     meta = {
       description = "Module of basic descriptive statistical functions";
-      homepage = "http://metacpan.org/release/Statistics-Descriptive";
+      homepage = "https://metacpan.org/release/Statistics-Descriptive";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -21338,7 +21338,7 @@ let
     };
     meta = {
       description = "Lib/Safe/Hole.pm";
-      homepage = "http://github.com/toddr/Safe-Hole";
+      homepage = "https://github.com/toddr/Safe-Hole";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       broken = stdenv.isDarwin;
     };
@@ -21572,7 +21572,7 @@ let
     perlPreHook = lib.optionalString stdenv.isi686 "export LD=$CC"; # fix undefined reference to `__stack_chk_fail_local'
     meta = {
       description = "Libvirt Perl API";
-      homepage = "http://libvirt.org";
+      homepage = "https://libvirt.org";
       license = with lib.licenses; [ gpl1 ];
       broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/perl534Packages.SysVirt.x86_64-darwin
     };
@@ -21619,7 +21619,7 @@ let
     propagatedBuildInputs = [ EnvPath FileWhich GamesSolitaireVerify InlineC ListMoreUtils MooX StringShellQuote TaskTestRunAllPlugins TemplateToolkit YAMLLibYAML ];
     meta = {
       description = "Install the CPAN dependencies of the Freecell Solver test suite";
-      homepage = "http://metacpan.org/release/Task-FreecellSolver-Testing";
+      homepage = "https://metacpan.org/release/Task-FreecellSolver-Testing";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -21645,7 +21645,7 @@ let
     buildInputs = [ TestRun TestRunCmdLine TestRunPluginAlternateInterpreters TestRunPluginBreakOnFailure TestRunPluginColorFileVerdicts TestRunPluginColorSummary TestRunPluginTrimDisplayedFilenames ];
     meta = {
       description = "Specifications for installing all the Test::Run";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -21958,7 +21958,7 @@ let
 
     meta = {
       description = "A Term::ReadLine driver based on Term::ReadLine::Perl, with special features for microblogging and the TTYtter client (q.v)";
-      homepage = "http://www.floodgap.com/software/ttytter";
+      homepage = "https://www.floodgap.com/software/ttytter";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -22263,7 +22263,7 @@ let
     buildInputs = [ TestFatal ];
     meta = {
       description = "Provides a bits_is() subroutine for testing binary data";
-      homepage = "http://metacpan.org/release/Test-Bits";
+      homepage = "https://metacpan.org/release/Test-Bits";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -22408,7 +22408,7 @@ let
     propagatedBuildInputs = [ IOAll ListMoreUtils MooX MooXlate ];
     meta = {
       description = "Split data-driven tests into several test scripts";
-      homepage = "http://metacpan.org/release/Test-Data-Split";
+      homepage = "https://metacpan.org/release/Test-Data-Split";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -22421,7 +22421,7 @@ let
       sha256 = "0mkw18q5agr30djxr1y68rcfw8aq20ws872hmv88f9gnynag8r20";
     };
     meta = {
-      homepage = "http://github.com/rjbs/Test-Deep";
+      homepage = "https://github.com/rjbs/Test-Deep";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -23126,7 +23126,7 @@ let
     buildInputs = [ TestPerlCritic ];
     meta = {
       description = "Check that all your files are tidy";
-      homepage = "http://metacpan.org/release/Test-PerlTidy";
+      homepage = "https://metacpan.org/release/Test-PerlTidy";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -23140,7 +23140,7 @@ let
     };
     meta = {
       description = "Check for POD errors in files";
-      homepage = "http://search.cpan.org/dist/Test-Pod";
+      homepage = "https://search.cpan.org/dist/Test-Pod";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -23166,7 +23166,7 @@ let
     propagatedBuildInputs = [ CaptureTiny Moose podlinkcheck ];
     meta = {
       description = "Tests POD for invalid links";
-      homepage = "http://search.cpan.org/dist/Test-Pod-LinkCheck";
+      homepage = "https://search.cpan.org/dist/Test-Pod-LinkCheck";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -23182,7 +23182,7 @@ let
     buildInputs = [ ModuleBuildTiny TestPod ];
     meta = {
       description = "Using this test module will check your POD for any http 404 links";
-      homepage = "http://search.cpan.org/dist/Test-Pod-No404s";
+      homepage = "https://search.cpan.org/dist/Test-Pod-No404s";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -23294,7 +23294,7 @@ let
     propagatedBuildInputs = [ IPCSystemSimple ListMoreUtils MooseXStrictConstructor TextSprintfNamed UNIVERSALrequire ];
     meta = {
       description = "Base class to run standard TAP scripts";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23328,7 +23328,7 @@ let
     propagatedBuildInputs = [ Moose ];
     meta = {
       description = "Define different interpreters for different test scripts with Test::Run";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23344,7 +23344,7 @@ let
     propagatedBuildInputs = [ Moose ];
     meta = {
       description = "Stop processing the entire test suite";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23362,7 +23362,7 @@ let
     doCheck=true;
     meta = {
       description = "Make the file verdict ('ok', 'NOT OK')";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23379,7 +23379,7 @@ let
     doCheck=true;
     meta = {
       description = "A Test::Run plugin that";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23395,7 +23395,7 @@ let
     propagatedBuildInputs = [ Moose ];
     meta = {
       description = "Trim the first components";
-      homepage = "http://web-cpan.shlomifish.org/modules/Test-Run";
+      homepage = "https://web-cpan.shlomifish.org/modules/Test-Run";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23411,7 +23411,7 @@ let
     propagatedBuildInputs = [ PathTiny ];
     meta = {
       description = "Tests that an external program is valgrind-clean";
-      homepage = "http://metacpan.org/release/Test-RunValgrind";
+      homepage = "https://metacpan.org/release/Test-RunValgrind";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23520,7 +23520,7 @@ let
     };
     meta = {
       description = "Test your SYNOPSIS code";
-      homepage = "http://metacpan.org/release/Test-Synopsis";
+      homepage = "https://metacpan.org/release/Test-Synopsis";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -23620,7 +23620,7 @@ let
     propagatedBuildInputs = [ FileFindObjectRule ];
     meta = {
       description = "Test for trailing space in source files";
-      homepage = "http://metacpan.org/release/Test-TrailingSpace";
+      homepage = "https://metacpan.org/release/Test-TrailingSpace";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -23787,7 +23787,7 @@ let
     };
     meta = {
       description = "Module to align text";
-      homepage = "http://metacpan.org/release/Text-Aligner";
+      homepage = "https://metacpan.org/release/Text-Aligner";
       license = with lib.licenses; [ free ];
     };
   };
@@ -23943,7 +23943,7 @@ let
     };
     meta = {
       description = "Various subroutines to format text";
-      homepage = "http://www.shlomifish.org/open-source/projects/Text-Format";
+      homepage = "https://www.shlomifish.org/open-source/projects/Text-Format";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = with maintainers; [ bcdarwin ];
     };
@@ -24355,7 +24355,7 @@ let
     buildInputs = [ TestWarn ];
     meta = {
       description = "Sprintf-like function with named conversions";
-      homepage = "http://metacpan.org/release/Text-Sprintf-Named";
+      homepage = "https://metacpan.org/release/Text-Sprintf-Named";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -24370,7 +24370,7 @@ let
     propagatedBuildInputs = [ TextAligner ];
     meta = {
       description = "Organize Data in Tables";
-      homepage = "http://metacpan.org/release/Text-Table";
+      homepage = "https://metacpan.org/release/Text-Table";
       license = with lib.licenses; [ isc ];
     };
   };
@@ -24820,7 +24820,7 @@ let
     };
     meta = {
       description = "Efficiently compute time from local and GMT time";
-      homepage = "http://metacpan.org/release/Time-Local";
+      homepage = "https://metacpan.org/release/Time-Local";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -25140,7 +25140,7 @@ let
     perlPreHook = lib.optionalString stdenv.isi686 "export LD=$CC"; # fix undefined reference to `__stack_chk_fail_local'
     meta = {
       description = "Unicode case-folding for case-insensitive lookups";
-      homepage = "http://metacpan.org/release/Unicode-CaseFold";
+      homepage = "https://metacpan.org/release/Unicode-CaseFold";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -25257,7 +25257,7 @@ let
     propagatedBuildInputs = [ URI ];
     meta = {
       description = "Find URIs in arbitrary text";
-      homepage = "http://metacpan.org/release/URI-Find";
+      homepage = "https://metacpan.org/release/URI-Find";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       mainProgram = "urifind";
     };
@@ -25274,7 +25274,7 @@ let
     buildInputs = [ TestFatal ];
     meta = {
       description = "Build a URI from a set of named parameters";
-      homepage = "http://metacpan.org/release/URI-FromHash";
+      homepage = "https://metacpan.org/release/URI-FromHash";
       license = with lib.licenses; [ artistic2 ];
     };
   };
@@ -25444,7 +25444,7 @@ let
     };
     meta = {
       description = "Associate user-defined magic to variables from Perl";
-      homepage = "http://search.cpan.org/dist/Variable-Magic";
+      homepage = "https://search.cpan.org/dist/Variable-Magic";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -25502,7 +25502,7 @@ let
     propagatedBuildInputs = [ DateTimeFormatISO8601 VMEC2 ];
     meta = {
       description = "Cache credentials respecting expiration time for IAM roles";
-      homepage = "http://search.cpan.org/dist/VM-EC2-Security-CredentialCache";
+      homepage = "https://search.cpan.org/dist/VM-EC2-Security-CredentialCache";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -25726,7 +25726,7 @@ let
     buildInputs = [ EncodeHanExtra ModuleUtil ];
     meta = {
       description = "Miscellaneous helpers for X11::Protocol connections";
-      homepage = "http://user42.tuxfamily.org/x11-protocol-other/index.html";
+      homepage = "https://user42.tuxfamily.org/x11-protocol-other/index.html";
       license = with lib.licenses; [ gpl1Plus gpl3Plus ];
     };
   };
@@ -26067,7 +26067,7 @@ let
     propagatedBuildInputs = [ DateTimeFormatMail DateTimeFormatW3CDTF XMLParser ];
     meta = {
       description = "Creates and updates RSS files";
-      homepage = "http://metacpan.org/release/XML-RSS";
+      homepage = "https://metacpan.org/release/XML-RSS";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -26339,7 +26339,7 @@ let
     perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC";
     meta = {
       description = "Fast, lightweight YAML loader and dumper";
-      homepage = "http://github.com/toddr/YAML-Syck";
+      homepage = "https://github.com/toddr/YAML-Syck";
       license = with lib.licenses; [ mit ];
     };
   };
@@ -26387,7 +26387,7 @@ let
     propagatedBuildInputs = [ HTTPHeadersActionPack HTTPMessage HashMultiValue IOHandleUtil ModuleRuntime Plack SubExporter TryTiny ];
     meta = {
       description = "A Perl port of Webmachine";
-      homepage = "http://metacpan.org/release/Web-Machine";
+      homepage = "https://metacpan.org/release/Web-Machine";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
