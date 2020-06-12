From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: init at 0.13.0.0
Date: Fri, 12 Jun 2020 18:51:30 +0000
Message-ID: <89795.c643432493@nixpkgs.nixlore.dev>
In-Reply-To: <89795@nixpkgs.nixlore.dev>
References: <89795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89795#issuecomment-643432493
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `haskellPackages.gitit` has the flag `hydraPlatforms = stdenv.lib.platforms.none;` set in it's definition in `hackage-packages.nix`.
