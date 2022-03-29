From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password: 1.12.2 -> 2.0.0
Date: Tue, 29 Mar 2022 00:37:11 +0000
Message-ID: <165321.c1081283348@nixpkgs.nixlore.dev>
In-Reply-To: <165321@nixpkgs.nixlore.dev>
References: <165321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165321#issuecomment-1081283348
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdreaver, I had a look through the `nixpkgs` manual, and it doesn't seem to address this situation directly. The closest thing I found was that breaking changes shouldn't be backported to stable branches which makes sense.

Given my experience with Nix over the last few years my sense is that, users like myself that choose to use `{nixpkgs,nixos}-unstable` as their default channel/branch, get the benefit of having the latest versions of packages, but that this is a double edged sword and sometimes there are costs, like new versions of packages having big changes. Folks running on unstable branches can always overlay in the version of the package from the latest stable branch if they want to continue running the old version of a given package.
