From: "yizhepku" <yizhepku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.10.1 -> unstable-2021-10-17
Date: Mon, 18 Oct 2021 01:15:56 +0000
Message-ID: <141976.c945244662@nixpkgs.nixlore.dev>
In-Reply-To: <141976@nixpkgs.nixlore.dev>
References: <141976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141976#issuecomment-945244662
X-GitHub-Login: yizhepku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't the path be possible to fix by just doing a substituteInPlace on the generated desktop file

Yes, that's doable.

> My main concern is that changing the package version to 2021-10-17 will effectively freeze the installed version for people who still use imperative package installs, i.e., nix-env -u will not do any upgrade of flameshot if this package in the future goes back to a release version such as 0.11 or whatever.

In that case could we just mark the version something like "0.10.2pre1"? 

I made this PR partly because @NewAM show me some upgrade-to-unstable PRs that were merged. They did not seem to be troubled by it.

* [tinycc: 0.9.27 -> unstable-2021-10-09 #141201](https://github.com/NixOS/nixpkgs/pull/141201)
* [pamixer: 1.4 -> unstable-2021-03-29 #139961](https://github.com/NixOS/nixpkgs/pull/139961)
