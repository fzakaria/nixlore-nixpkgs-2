From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Fri, 01 Oct 2021 12:29:27 +0000
Message-ID: <139967.c932186960@nixpkgs.nixlore.dev>
In-Reply-To: <139967@nixpkgs.nixlore.dev>
References: <139967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139967#issuecomment-932186960
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this perculate automatically?

No, but I can upgrade it manually or commit a workaround until the next hackage bump, I'll check.

> Is there more you’d like me to do?

If you want to, consider adding yourself and your packages to `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml` in the `package-mantainers` section. Then you'll get pinged automatically about any breakages and they'll get a second look in general.
