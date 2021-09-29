From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Wed, 29 Sep 2021 08:09:35 +0000
Message-ID: <138407.c929941509@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-929941509
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, now I actually get your point. There are a lot less places where a `foo_version` package appears in our overrides, but we actually have quite a lot of `foo_version` packages in hackage-packages.nix. If the requirement is simply to keep all of those that will probably not be very hard with a slight amendment to the freeze derivation. Of course this bloats the package set even more.
