From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/54] apple_sdk.frameworks: Add AuthenticationServices
Date: Fri, 06 Nov 2020 07:46:03 +0000
Message-ID: <103002.patch.473a80450919@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/473a80450919701ad86095ef26b21135987e16af
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 6a360e6c0584..127151bbb947 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -17,6 +17,8 @@ with frameworks; with libs; {
   AudioToolbox            = [ CoreAudio CoreMIDI ];
   AudioUnit               = [ AudioToolbox Carbon CoreAudio ];
   AudioVideoBridging      = [ Foundation ];
+  # Available with SDK 10.15
+  AuthenticationServices  = [];
   Automator               = [];
   CFNetwork               = [];
   CalendarStore           = [];
