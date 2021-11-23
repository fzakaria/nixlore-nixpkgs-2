From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xxh: formatting
Date: Tue, 23 Nov 2021 21:32:56 +0000
Message-ID: <147189.patch.a37d5183204a@nixpkgs.nixlore.dev>
In-Reply-To: <147189@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189/commits/a37d5183204a2587780691b52955a31487a17753
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/xxh/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
index c6a7769fd0b8..3cc862cb48ed 100644
--- a/pkgs/tools/networking/xxh/default.nix
+++ b/pkgs/tools/networking/xxh/default.nix
@@ -1,14 +1,18 @@
 { lib, fetchFromGitHub, buildPythonApplication, pexpect, pyyaml, openssh }:
+
 buildPythonApplication rec{
   pname = "xxh";
   version = "0.8.7";
+
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
     hash = "sha256-AKfiFBaV8DC/Z7Bc+ZpwcJor/mzYomUaQKKobKXICn4=";
   };
+
   propagatedBuildInputs = [ pexpect pyyaml openssh ];
+
   meta = with lib; {
     description = "Bring your favorite shell wherever you go through the ssh";
     homepage = "https://github.com/xxh/xxh";
