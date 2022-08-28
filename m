From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] python310Packages.google-*: mass update
Date: Sun, 28 Aug 2022 13:44:11 +0000
Message-ID: <187800.c1229460154@nixpkgs.nixlore.dev>
In-Reply-To: <187800@nixpkgs.nixlore.dev>
References: <187800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187800#issuecomment-1229460154
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about moving apache-beam out of pythonPackages?

apache-beam is a widely relied upon python package. It's inclusion in pythonPackages is essential. One can't just kick someone else's package out of pythonPackages any time it mildly inconveniences one of their PRs.

> It relies on scikit-learn.

I'm looking at [the derivation](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/python-modules/apache-beam/default.nix), but I'm not seeing that... How does it rely on scikit-learn?
