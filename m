From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Fri, 02 Jul 2021 21:56:51 +0000
Message-ID: <127438.c873275060@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-873275060
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I don‘t completely understand this error message, but this could actually be a packaging bug by upstream. i.e. an error in some cabal file.

Note, that not all plugins are yet supported on ghc 9.0 but I think we enable them all by default. So you will need to disable some cabal flags to have a chance for hls to compile.
