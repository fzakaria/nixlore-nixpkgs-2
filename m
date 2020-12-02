From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer v2.8.0 -> v2.9.0
Date: Wed, 02 Dec 2020 08:57:06 +0000
Message-ID: <105576.c737089420@nixpkgs.nixlore.dev>
In-Reply-To: <105576@nixpkgs.nixlore.dev>
References: <105576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105576#issuecomment-737089420
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like to try sending a pull request @d4g?

Just change these two fields in the `pkgs/development/python-modules/openrazer/common.nix` file:

* set `version` to `2.9.0`
* set `src.sha256` to `1js7hq7zx5kj99brffrfaaah283ydkffmmrzsxv4mkd3nnd6rykk` (hash obtained by running `nix-prefetch-url -A python3Packages.openrazer.src` after changing the version)
