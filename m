From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Tue, 04 Jul 2023 13:39:06 +0000
Message-ID: <241386.r1512906155@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#pullrequestreview-1512906155
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reviewed one package as an example of the changes required for most packages.

But my primary concern is that these are not generic python libraries used outside of xonsh, so they should not live in `pkgs/development/python-modules` or `pkgs/top-level/python-packages.nix`.

They should likely land in an environment managed within `pkgs/shells/xonsh`.
