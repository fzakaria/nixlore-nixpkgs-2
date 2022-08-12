From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Fri, 12 Aug 2022 17:34:50 +0000
Message-ID: <126829.c1213354796@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-1213354796
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pwaller There is no real solution afaik, since cross wouldn't work from `x86_64-linux`, only `x86_64-darwin` (which does) due to some impure stuff it needs.

This issue is mostly about a nice to have cleanup of the darwin stdenv bootstrapping.
