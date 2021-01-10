From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/85] perl-packages: stdenv.lib -> lib
Date: Sun, 10 Jan 2021 14:47:03 +0000
Message-ID: <108956.patch.276f91ec394f@nixpkgs.nixlore.dev>
In-Reply-To: <108956@nixpkgs.nixlore.dev>
References: <108956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108956/commits/276f91ec394f2a2216ae98644bed43fd07814dbf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library does not depend on stdenv, that `stdenv` exposes `lib` is
an artifact of the ancient origins of nixpkgs.
---
 pkgs/top-level/perl-packages.nix | 2648 +++++++++++++++---------------
 1 file changed, 1324 insertions(+), 1324 deletions(-)

[nixlore: this patch is 401288 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/276f91ec394f2a2216ae98644bed43fd07814dbf.patch
