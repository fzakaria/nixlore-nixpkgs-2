From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] texlive: simplify parser
Date: Sun, 02 May 2021 13:32:23 +0000
Message-ID: <121511.patch.2fb2fc98ea7f@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/2fb2fc98ea7fde7184e3c14422cf97c5d4f4b273
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    10 +-
 .../tex/texlive/texlive-snapshot.tlpdb.json   | 22446 +++++++---------
 .../typesetting/tex/texlive/tlpdb2json.pl     |   279 +-
 3 files changed, 10430 insertions(+), 12305 deletions(-)

[nixlore: this patch is 3182983 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl b/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl

The whole patch: https://github.com/NixOS/nixpkgs/commit/2fb2fc98ea7fde7184e3c14422cf97c5d4f4b273.patch
