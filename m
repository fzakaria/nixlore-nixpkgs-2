From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary of Haskell package Ormolu is not linked into Haskell environment
Date: Fri, 26 Feb 2021 05:03:10 +0000
Message-ID: <113684.c786412803@nixpkgs.nixlore.dev>
In-Reply-To: <113684@nixpkgs.nixlore.dev>
References: <113684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113684#issuecomment-786412803
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be consistent, one should probably remove the fourmolu and other binaries also when using ghcWithPackages

I agree that what we have now is not really consistent.

However, I don't think this is a problem specifically with the Haskell stuff, but more of a problem with nixpkgs in general.  (I'd ideally like to close this issue in favor of a more general issue about nixpkgs, but I couldn't really find a more appropriate issue.  If anyone knows of a better issue describing the inconsistency of the separate outputs, please feel free to close this issue.)

There are functions in `lib` that help with this problem:

https://github.com/NixOS/nixpkgs/blob/8625f944fa1f2b7e2ccf377cfc7033bc6e5bac10/lib/attrsets.nix#L475-L490
