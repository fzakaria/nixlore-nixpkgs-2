From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Sat, 04 Dec 2021 07:23:21 +0000
Message-ID: <119522.c985983940@nixpkgs.nixlore.dev>
In-Reply-To: <119522@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#issuecomment-985983940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be useful to skip [`fixPkgAddMissingSha1`](https://github.com/NixOS/nixpkgs/blob/bb9bd465b625bfc971908c5d3d84ce517e1c0691/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js#L37) when `pkg.integrity` is present since the resolved sha1 will presumably be not necessary in that case.
