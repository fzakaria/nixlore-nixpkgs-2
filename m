From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Thu, 18 Aug 2022 21:11:22 +0000
Message-ID: <181171.c1219967974@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#issuecomment-1219967974
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Steam FHS does this too](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/fhsenv.nix#L28-L30) but it's fine to leave it out of this change as it has some indirection, probably better to be in a separate PR.
