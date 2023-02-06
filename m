From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serf: unpin openssl_1_1
Date: Mon, 06 Feb 2023 12:01:47 +0000
Message-ID: <214917.c1418969936@nixpkgs.nixlore.dev>
In-Reply-To: <214917@nixpkgs.nixlore.dev>
References: <214917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214917#issuecomment-1418969936
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214917` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages failed to build:

- apacheHttpdPackages.subversion
- cabal2nix
- dep2nix
- git-doc
- gitFull
- gitSVN
- hydra_unstable
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- patroni
- perl534Packages.SVNSimple
- perl536Packages.SVNSimple
- python310Packages.pysvn
- ydiff (python310Packages.ydiff)
- python311Packages.pysvn
- python311Packages.ydiff
- rabbitvcs
- rapidsvn
- subversion
- subversionClient
- svn-all-fast-export
- svn2git
- svnfs
- vcstool
- wp4nix

  1 package built:

- serf
