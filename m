From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meguca: remove
Date: Fri, 21 Aug 2020 20:38:22 +0000
Message-ID: <95920.c678482829@nixpkgs.nixlore.dev>
In-Reply-To: <95920@nixpkgs.nixlore.dev>
References: <95920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95920#issuecomment-678482829
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meguca` is still in `all-packages.nix` and breaks `nix-shell maintainers/scripts/update.nix --argstr maintainer blah`'s evaluation

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L16274
