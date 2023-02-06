From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskellPackages.hslua-core: build fails
Date: Mon, 06 Feb 2023 12:56:38 +0000
Message-ID: <214916.c1419037599@nixpkgs.nixlore.dev>
In-Reply-To: <214916@nixpkgs.nixlore.dev>
References: <214916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214916#issuecomment-1419037599
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream reports: https://github.com/hslua/hslua/issues/132#issuecomment-1419012817

It seems we can skip tests for `pkgsMusl.haskellPackages.hslua-core` for the moment, while a solution isn't known. And add a comment to upstream issue (https://github.com/hslua/hslua/issues/106) that handles the case.

---
Update: This is actually a known issue that has a comment in: `pkgs/development/haskell-modules/configuration-common.nix` Line 2337. Will just update it.
