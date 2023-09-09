From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: default to v15 in 23.11
Date: Sat, 09 Sep 2023 20:14:39 +0000
Message-ID: <254268.r1618689451@nixpkgs.nixlore.dev>
In-Reply-To: <254268@nixpkgs.nixlore.dev>
References: <254268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254268#pullrequestreview-1618689451
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This also needs a change in `all-packages.nix` to change the default `postgresql` and `postgresqlPackages` expressions.

EDIT: Specifically, look here &mdash; https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L27276-L27289

Please swap 14 and 15, and make sure the entries are otherwise sorted as they are now.
