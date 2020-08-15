From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Sat, 15 Aug 2020 22:04:24 +0000
Message-ID: <95536.c674451579@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-674451579
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil can you elaborate on

> However after testing this I noticed that this caches more than needed due to multiple outputs not being handled separately. Since I had such an inputDerivation in the repo, I was able to compare it directly: Above command resulted in 653 paths, whereas inputDerivation only needed 475.

Are you referring to derivations that produce multiple outputs ?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh

It's not clear what you mean by "not being handled separately"; can you explain it in turns of the graph-closures?
