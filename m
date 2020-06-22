From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: swftools-0.9.2: 17 advisories [8.8]
Date: Mon, 22 Jun 2020 21:42:34 +0000
Message-ID: <90991.c647784198@nixpkgs.nixlore.dev>
In-Reply-To: <90991@nixpkgs.nixlore.dev>
References: <90991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90991#issuecomment-647784198
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I cannot *just* remove `swftools` as it is a dependency of `infoqscraper` ([nixpkgs ref](https://github.com/NixOS/nixpkgs/blob/01d4e2fe332420684803170597d1b88e9f826303/pkgs/development/python-modules/infoqscraper/default.nix#L24), [upstream ref](https://github.com/cykl/infoqscraper/wiki/Setting-up)).
Cc @edwtjo .
