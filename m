From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: fix nix-env version parsing
Date: Sat, 30 Apr 2022 09:04:23 +0000
Message-ID: <170967.c1113953680@nixpkgs.nixlore.dev>
In-Reply-To: <170967@nixpkgs.nixlore.dev>
References: <170967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170967#issuecomment-1113953680
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently other packages like `firefox` and `julia` put the `-bin` into the `pname`, e.g. here:

https://github.com/NixOS/nixpkgs/blob/f678ad7c7a306f5a073fbb68e93a074ca2d1f054/pkgs/development/compilers/julia/1.6-bin.nix#L4-L5

Should we do that as well instead?

That way e.g. `nix search` makes clear that this is a binary package.
