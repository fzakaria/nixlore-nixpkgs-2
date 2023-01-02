From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: movie-monad is outdated 0.0.5.0 -> 0.0.7.0
Date: Mon, 02 Jan 2023 00:58:27 +0000
Message-ID: <204544.c1368585760@nixpkgs.nixlore.dev>
In-Reply-To: <204544@nixpkgs.nixlore.dev>
References: <204544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204544#issuecomment-1368585760
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Birdthatcantfly could you open an issue on their github asking them to make a release to Hackage?

We have an automated system in Nixpkgs for pulling the lastest packages from Hackage.

Although, you might want to confirm that `movie-monad-0.0.7.0` would actually build on Nixpkgs.  It looks like the release was from 4 years ago, so it is possible that it won't easily build with ghc-9.2.
