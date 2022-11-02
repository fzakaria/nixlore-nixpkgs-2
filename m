From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: check if NIX_CC exists before using it
Date: Wed, 02 Nov 2022 15:47:15 +0000
Message-ID: <192943.c1300728854@nixpkgs.nixlore.dev>
In-Reply-To: <192943@nixpkgs.nixlore.dev>
References: <192943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192943#issuecomment-1300728854
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The run-time libc detection was added after 22.05 in #181431. Here's the simpler patch currently in 22.05, which doesn't have the new checks: https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/tools/build-managers/cmake/search-path.patch

I don't think #181431 should be backported, so this shouldn't be either.

Though, should we be targeting staging for this, considering the Darwin rebuilds?
