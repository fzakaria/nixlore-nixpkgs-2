From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghcjs.ghcWithPackages` fails with "error: value is a path while a set was expected" for certain packages
Date: Tue, 10 May 2022 10:14:43 +0000
Message-ID: <158600.c1122196952@nixpkgs.nixlore.dev>
In-Reply-To: <158600@nixpkgs.nixlore.dev>
References: <158600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1122196952
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building a few environments with ghcjs and everything seems to be working as expected. Note that none of the examples you have given in your comment can be expected to work, however, as they all depend on `text-short` which doesn't support GHCJS at the moment: https://github.com/haskell-hvr/text-short/issues/5
