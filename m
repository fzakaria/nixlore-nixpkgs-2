From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-packages: stdenv.lib -> lib
Date: Sun, 10 Jan 2021 10:09:53 +0000
Message-ID: <108927.patch.33aeb4d9d4a3@nixpkgs.nixlore.dev>
In-Reply-To: <108927@nixpkgs.nixlore.dev>
References: <108927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108927/commits/33aeb4d9d4a3959d8180edb89cbada8340980f69
X-GitHub-Login: Profpatsch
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/33aeb4d9d4a3959d8180edb89cbada8340980f69.patch
