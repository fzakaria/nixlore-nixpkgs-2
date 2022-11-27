From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] ns-3: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:13 +0000
Message-ID: <203342.patch.61a9e58e93fc@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/61a9e58e93fcd4a57b9d0ddf0b1b41bcd328f5ba
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns-3/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
index 9f80470eff2c..52a26ef89a10 100644
--- a/pkgs/development/libraries/science/networking/ns-3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns-3/default.nix
@@ -16,13 +16,13 @@
 , withExamples ? false
 
 # very long
-, withManual ? false, doxygen ? null, graphviz ? null, imagemagick ? null
+, withManual ? false, doxygen, graphviz, imagemagick
 # for manual, tetex is used to get the eps2pdf binary
 # texlive to get latexmk. building manual still fails though
-, dia, tetex ? null, ghostscript ? null, texlive ? null
+, dia, tetex, ghostscript, texlive
 
 # generates python bindings
-, pythonSupport ? false, ncurses ? null
+, pythonSupport ? false, ncurses
 
 # All modules can be enabled by choosing 'all_modules'.
 # we include here the DCE mandatory ones
