From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add a default NIX_BUILD_CORES variable
Date: Sat, 24 Jun 2023 07:29:08 +0000
Message-ID: <239523.c1605297770@nixpkgs.nixlore.dev>
In-Reply-To: <239523@nixpkgs.nixlore.dev>
References: <239523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239523#issuecomment-1605297770
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious that under what circumstance would NIX_BUILD_CORES be undefined? There are numerous references to NIX_BUILD_CORES in nixpkgs and most of them does not seem to handle that case.

Edit: when it is used outside of stdenv, e.g. as the standalone prefetch script.
