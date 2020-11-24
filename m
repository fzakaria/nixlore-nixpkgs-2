From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: fix tests on ppc64
Date: Tue, 24 Nov 2020 06:11:58 +0000
Message-ID: <104742.c732676779@nixpkgs.nixlore.dev>
In-Reply-To: <104742@nixpkgs.nixlore.dev>
References: <104742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104742#issuecomment-732676779
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively we could refactor [bintools-wrapper dynamicLinker](https://github.com/NixOS/nixpkgs/blob/da12fc683846f3dcac07eb353cf0ec69e907ccd0/pkgs/build-support/bintools-wrapper/default.nix#L50-L66) a bit so it could be used here as well. This would have the benefit of fixing some other platforms we may wish to bootstrap to in the future.
