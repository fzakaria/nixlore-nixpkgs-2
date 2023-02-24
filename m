From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper-cpp: add platforms to meta
Date: Fri, 24 Feb 2023 23:08:28 +0000
Message-ID: <218107.patch.591d9f821425@nixpkgs.nixlore.dev>
In-Reply-To: <218107@nixpkgs.nixlore.dev>
References: <218107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218107/commits/591d9f82142557a513033950f5e318f013911b97
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index a55c83028151..2398b5483ea6 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/ggerganov/whisper.cpp";
     license = licenses.mit;
+    platforms = platforms.all;
     maintainers = with maintainers; [ dit7ya ];
   };
 }
