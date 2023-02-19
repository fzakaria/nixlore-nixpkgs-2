From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] python310Packages: Normalize attribute names, pnames, dirnames
Date: Sun, 19 Feb 2023 22:41:18 +0000
Message-ID: <217217.c1436117391@nixpkgs.nixlore.dev>
In-Reply-To: <217217@nixpkgs.nixlore.dev>
References: <217217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217217#issuecomment-1436117391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We provide aliases in what is currently an append-only way through `pkgs/top-level/python-aliases.nix`, while at the same time converting all in-tree usage to the new name, to allow using nixpkgs without aliases enabled.

There currently is no way to issue a deprecation waring for aliased packages, but I agree there should be.
