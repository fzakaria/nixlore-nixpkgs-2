From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_LIB64_IN_SELF_RPATH leaks through to cross-builds
Date: Thu, 16 Mar 2023 01:57:41 +0000
Message-ID: <221350.c1471160864@nixpkgs.nixlore.dev>
In-Reply-To: <221350@nixpkgs.nixlore.dev>
References: <221350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221350#issuecomment-1471160864
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the offending line:

https://github.com/NixOS/nixpkgs/blob/4700c7a64bbb80783ed21c2f0a501c43a98a8829/pkgs/stdenv/linux/default.nix#L118

but I'm not sure whether the `x86_64-linux` check should be moved elsewhere or whether the check should use something else than `system`.
