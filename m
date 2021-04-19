From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: rename fetchPypi -> fetchFromPyPI
Date: Mon, 19 Apr 2021 20:27:35 +0000
Message-ID: <119896.patch.31513e51add7@nixpkgs.nixlore.dev>
In-Reply-To: <119896@nixpkgs.nixlore.dev>
References: <119896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119896/commits/31513e51add76b64a295e9645e97b3c0413ad6ac
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rename does two things:

1. Brings the capitization in line with the preferred capitization:
   PyPI is short for "Python Package Index" and references itself with
   this capitalized name.
2. Adds "From". This is for consistency with other fetchers, which use
   from when fetching from a central or default repository:
     * fetchFromGitHub
     * fetchFromGitLab
     * fetchFromSourcehut
     * etc.
   A fetcher without "From" is used for fetchers without a central or
   default repository:
     * fetchurl
     * fetchpatch
     * fetchgit
     * fetchzip
     * etc.
   Since PyPI has a central repository, it should use the first pattern.
---
[nixlore: this commit changes 3048 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/31513e51add76b64a295e9645e97b3c0413ad6ac.patch
