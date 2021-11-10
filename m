From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-configurable: rename from vim_configurable
Date: Wed, 10 Nov 2021 15:30:05 +0000
Message-ID: <145351.c965402282@nixpkgs.nixlore.dev>
In-Reply-To: <145351@nixpkgs.nixlore.dev>
References: <145351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145351#issuecomment-965402282
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dashes are now valid as part of identifiers and attribute names.

https://nixos.org/manual/nix/stable/release-notes/rl-1.2.html?highlight=dash#release-12-2012-12-06

most of the packages that use _ in the name are probably pre-2012 


this isn't a upstream package so the below doesn't apply to this

> Dashes in the package name should be preserved in new variable names, rather than converted to underscores or camel cased — e.g., http-parser instead of http_parser or httpParser. The hyphenated style is preferred in all three package names. 

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
