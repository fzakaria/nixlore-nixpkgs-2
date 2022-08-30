From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Tue, 30 Aug 2022 19:05:11 +0000
Message-ID: <188993.r1090831823@nixpkgs.nixlore.dev>
In-Reply-To: <188993@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#pullrequestreview-1090831823
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome! I don't have any complaints after a quick look through the commits.

I think it's good to point out a bit more that https://github.com/pennae/nix-doc-munge was used for the automatic replacements, also mentioning what exact version and command line was used for that, so that it can be reproduced.

I also had a look through the man page and the html listing to find any breakages, but couldn't find any! The only thing which I noticed has changed is your changes in c92cfa18babe0e916361734493dcf89f8ddc3cce, which is an improvement.

From my perspective, this can be merged!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
