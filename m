From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Fri, 08 Jan 2021 08:28:28 +0000
Message-ID: <108750.c756621910@nixpkgs.nixlore.dev>
In-Reply-To: <108750@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#issuecomment-756621910
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/applications/misc/far2l/default.nix:1:1 called without required argument 'smbclient', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/lib/customisation.nix:69:16`
Means it's using a package alias, and should reference it by the canonical name instead? Like, `smbclient = samba; # added 2018-04-25` in `pkgs/top-level/aliases.nix:574` ?
