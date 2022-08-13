From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] serenity: regenerate libraries
Date: Sat, 13 Aug 2022 19:36:52 +0000
Message-ID: <186484.patch.d025022139e8@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/d025022139e82996a1afe2500dc9a0b50ea4befb
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/serenity/libraries.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/serenity/libraries.nix b/pkgs/os-specific/serenity/libraries.nix
index dece557d47fa..15227d60b659 100644
--- a/pkgs/os-specific/serenity/libraries.nix
+++ b/pkgs/os-specific/serenity/libraries.nix
@@ -44,7 +44,7 @@
   LibLocale                 = { inherit LibC LibCore LibUnicode; };
   LibMain                   = {};
   LibManual                 = { inherit LibC LibCore LibFileSystem; };
-  LibMarkdown               = { inherit LibC LibJS LibRegex; };
+  LibMarkdown               = { inherit LibC LibJS LibRegex LibSyntax; };
   LibPCIDB                  = { inherit LibC; };
   LibPDF                    = { inherit LibC LibCompress LibCore LibCrypto LibGfx LibIPC LibTextCodec; };
   LibPartition              = { inherit LibC LibCore; };
@@ -57,17 +57,17 @@
   LibSymbolication          = { inherit LibC LibCore LibDebug LibFileSystem; };
   LibSyntax                 = { inherit LibC; };
   LibSystem                 = {};
-  LibTLS                    = { inherit LibC LibCore LibCrypto; };
+  LibTLS                    = { inherit LibC LibCore LibCrypto LibFileSystem; };
   LibTest                   = { inherit LibC; };
   LibTextCodec              = { inherit LibC; };
   LibThreading              = { inherit LibC LibCore; };
   LibUSBDB                  = { inherit LibC; };
   LibUnicode                = { inherit LibC LibCore; };
   LibVT                     = { inherit LibC LibConfig LibCore LibDesktop LibGUI LibGfx; };
-  LibVideo                  = { inherit LibAudio LibC LibCore LibGfx LibIPC; };
+  LibVideo                  = { inherit LibAudio LibC LibCore LibGfx LibIPC LibThreading; };
   LibVirtGPU                = { inherit LibC LibCore; };
   LibWasm                   = { inherit LibC LibCore LibJS; };
-  LibWeb                    = { inherit LibC LibCore LibCrypto LibGL LibGUI LibGemini LibGfx LibHTTP LibIDL LibIPC LibJS LibLocale LibMarkdown LibRegex LibSoftGPU LibSyntax LibTextCodec LibUnicode LibWasm LibXML; };
+  LibWeb                    = { inherit LibC LibCore LibCrypto LibGL LibGUI LibGemini LibGfx LibHTTP LibIDL LibIPC LibJS LibLocale LibMarkdown LibRegex LibSoftGPU LibSyntax LibTextCodec LibUnicode LibVideo LibWasm LibXML; };
   LibWebSocket              = { inherit LibC LibCore LibCrypto LibTLS; };
   LibWebView                = { inherit LibC LibCore LibFileSystemAccessClient LibGUI LibGfx LibIPC LibProtocol LibWeb; };
   LibX86                    = { inherit LibC; };
