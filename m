From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] mediawiki: 1.34.4 -> 1.35.1
Date: Mon, 01 Feb 2021 12:59:36 +0000
Message-ID: <111550.r580327042@nixpkgs.nixlore.dev>
In-Reply-To: <111550@nixpkgs.nixlore.dev>
References: <111550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111550#pullrequestreview-580327042
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Built `nixos/tests/mediawiki.nix`
- Scanned the [`HISTORY`](https://phabricator.wikimedia.org/source/mediawiki/browse/master/HISTORY) file of mediawiki for breaking changes. I didn't read all of it, but couldn't see anything too bad on first glance.
- Grepped for mediawiki in NixOS release notes and couldn't find any occurence. That tells me that people usually aren't seeing mediawiki bumps as breaking changes.

In an ideal world we would backport the security fixes, but we don't have the resources for it.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
