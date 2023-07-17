From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: remove dependency on libmongo-client
Date: Mon, 17 Jul 2023 11:38:41 +0000
Message-ID: <243960.patch.ac7076336307@nixpkgs.nixlore.dev>
In-Reply-To: <243960@nixpkgs.nixlore.dev>
References: <243960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243960/commits/ac7076336307928814d58f6cc4b2f1575f815ac8
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libmongo-client no longer exists on github and because of that nix-build with --check fails
---
 pkgs/top-level/all-packages.nix | 81213 +++++++++++++++---------------
 1 file changed, 40607 insertions(+), 40606 deletions(-)

[nixlore: this patch is 2784082 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ac7076336307928814d58f6cc4b2f1575f815ac8.patch
