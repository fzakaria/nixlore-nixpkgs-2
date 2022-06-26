From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Sun, 26 Jun 2022 18:05:29 +0000
Message-ID: <173702.c1166603684@nixpkgs.nixlore.dev>
In-Reply-To: <173702@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#issuecomment-1166603684
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 thanks to @vcunat I think the problem nixpkgs-review hits this eval issue is because it's disabling `allowAliases` option; which is what `testVersion` is. ...but as I said above, this PR doesn't touch any packages relying on aliases.

BTW, I also filed #179226 to remove use of `testVersion` from master.
