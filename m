From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: throw on old override interface
Date: Fri, 04 Feb 2022 17:35:08 +0000
Message-ID: <156971.c1030203466@nixpkgs.nixlore.dev>
In-Reply-To: <156971@nixpkgs.nixlore.dev>
References: <156971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156971#issuecomment-1030203466
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Main point about `useLLVM` is that we use that in `stdenv` as well, so I was thinking it would make more sense to go into that direction (because it's much harder to change the name in `stdenv`).

For stdenv the long-term (speculative) plan is to remove `useLLVM` and turn it into fine-grained flags. See this comment: https://github.com/NixOS/nixpkgs/blob/63a6539b76aaa8d8260bd34137c13740a1f977f6/pkgs/build-support/cc-wrapper/default.nix#L314-L320
So I wouldn't use stdenv as a reference point.
