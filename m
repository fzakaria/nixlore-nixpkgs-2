From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] thunderbird: mark 78.14.0 insecure
Date: Sun, 31 Oct 2021 06:44:31 +0000
Message-ID: <143942.patch.5f60ed2d7c49@nixpkgs.nixlore.dev>
In-Reply-To: <143942@nixpkgs.nixlore.dev>
References: <143942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143942/commits/5f60ed2d7c49564c3949eb7de28e7a208d8c0bf5
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/thunderbird/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 5c566514e41a..c5c75c79ba85 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -351,5 +351,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     license = licenses.mpl20;
+    knownVulnerabilities = ["EOL.  Firefox 78.15 fixes some vulnerabilities: https://www.mozilla.org/en-US/security/advisories/mfsa2021-44/"];
   };
 }
