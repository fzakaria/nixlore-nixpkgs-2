From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTux: explicitly link X libraries
Date: Tue, 30 Aug 2022 06:03:16 +0000
Message-ID: <188056.c1231183441@nixpkgs.nixlore.dev>
In-Reply-To: <188056@nixpkgs.nixlore.dev>
References: <188056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188056#issuecomment-1231183441
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vpfeiffer and @astrobeastie, could you take a look?

    git remote add cnx https://github.com/McSinyx/nixpkgs # or clone it if you don't have a local checkout
    git checkout cnx/supertux
    NIX_PATH=/path/to/nixpkgs/.. nix-shell -p superTux --run supertux2
