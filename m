From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coqprime: init at 8.12 for Coq 8.12
Date: Wed, 02 Sep 2020 07:43:57 +0000
Message-ID: <96954.patch.a4c9ddc532d2@nixpkgs.nixlore.dev>
In-Reply-To: <96954@nixpkgs.nixlore.dev>
References: <96954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96954/commits/a4c9ddc532d2e863a9adc085ae267a26faac4e39
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coqprime/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/coq-modules/coqprime/default.nix b/pkgs/development/coq-modules/coqprime/default.nix
index 0ead97ffbf0f..f16341ddbd1b 100644
--- a/pkgs/development/coq-modules/coqprime/default.nix
+++ b/pkgs/development/coq-modules/coqprime/default.nix
@@ -20,6 +20,10 @@ let
         "8.9" = v_8_8;
         "8.10" = v_8_10;
         "8.11" = v_8_10;
+	"8.12" = {
+	  version = "8.12";
+          sha256 = "1slka4w0pya15js4drx9frj7lxyp3k2lzib8v23givzpnxs8ijdj";
+	};
       };
   param = params.${coq.coq-version};
 in
